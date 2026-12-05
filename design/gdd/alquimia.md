# Alquimia

> **Status**: Designed (pendente de review)
> **Author**: usuário + Claude
> **Last Updated**: 2026-12-03
> **Last Verified**: 2026-12-03
> **Implements Pillar**: (sem pillars definidos; vem do brief: monster building com risco real antes da arena)

## Summary

A Alquimia cria poções a partir de ingredientes; o jogador as lança em tempo real na Arena, com limite por luta, para curar a criatura ou dar efeitos temporários. É a primeira ação do jogador durante a luta.

> **Quick reference** — Layer: `Feature` · Priority: `MVP` · Key deps: `Estações, Terminal (Shopping), Arena, Criatura, Inimigos` *(Layer e Priority inferidos do brief, sem systems index)*

## Overview

A Alquimia é a estação, liberada no Dia 3, onde o jogador transforma ingredientes em poções. Cada poção é jogada **em tempo real durante a luta**: o jogador clica numa poção carregada e ela cura a criatura ou dá um efeito de curta duração, sem pausar a luta, com um limite por luta para não virar clicker. É a primeira vez que o jogador age na Arena, e o limite o mantém como um **apoio ao build**, não um controle direto. Poções custam ingredientes e vez, então ele decide o que fabricar e quando gastar. O jogador sente que **tem uma carta na manga**: a criatura é dele, e a poção certa no segundo certo salva a rodada, ou é desperdiçada se ele agir cedo demais.

## Detailed Design

### Core Rules

1. **Liberação:** a Alquimia chega no Dia 3 (`unlock_alch`). Antes disso não existe e o Shopping não vende ingrediente.
2. **Ingredientes** (Shopping, compra direta, entram no estoque): **Pó de Osso** (5) e **Bile Cinzenta** (5).
3. **Receitas fixas** (3 no MVP; instantâneo, sem minigame): o jogador escolhe a poção e a estação gasta os ingredientes.
   - **Tônico de Reparo:** 2 Pó de Osso (10). Cura **40 de Vida** na hora.
   - **Elixir de Ferro:** 1 Pó de Osso + 1 Bile (10). **+3 de Resistência por 6 turnos**.
   - **Frasco de Fúria:** 2 Bile (10). **+50% de Força por 5 turnos**.
4. **Estoque de poções:** a poção fabricada vai ao estoque e fica lá até ser lançada. **Poção não usada fica no estoque** para as próximas lutas **e para os dias seguintes**; o mesmo vale para ingredientes (regra do estoque em `criatura.md`, regra 11).
5. **Lançar na Arena:** durante a luta, os botões das poções em estoque aparecem; o jogador clica numa (ou aperta 1, 2 ou 3) e ela entra **no início do próximo turno**, antes de qualquer golpe (passo 0 da ordem do turno em `arena.md`; o lançamento fica registrado com o número do turno). **Limite: 1 lançamento por luta** (2 a partir do N2).
6. **Efeitos:** a cura é fixa e tampada na Vida máxima. Resistência e Força valem pela duração em turnos. Lançar a mesma poção com o efeito ativo **renova a duração e não acumula**. O efeito termina com a luta.
7. **Quando não dá para lançar:** com a luta pausada ou resolvida, sem poção em estoque, ou com o limite da luta atingido. "Pular" resolve o resto da luta **sem lançar**, e as poções ficam no estoque.
8. **Melhorias da estação** (Manutenção de Bancadas, custo 1/2/3, acumulativas):
   - **N1:** +25% no efeito das poções (cura 50; Resistência `round(3 × 1,25) = 4`; Força +62,5%).
   - **N2:** 2 lançamentos por luta.
   - **N3:** cada receita fabrica **2 poções** pelo mesmo custo.
9. **Equipamento e partes não interferem:** poções são independentes do build; o tipo da runa não muda o efeito.
10. **O jogador não pode:** fabricar sem ingredientes, comprar poção pronta no Shopping (só ingredientes), nem lançar poção com a luta pausada ou fora da luta.

**Mudança na Arena** (já aplicada em `arena.md`): a regra 9 passa a "o jogador só age lançando poções (Alquimia); não abre o terminal nem estações", e a Open Question 1 da Arena fica respondida por este GDD.

### States and Transitions

| Estado | Vai para | Quando |
|---|---|---|
| Indisponível | Disponível | O dia chega ao Dia 3 (`unlock_alch`) |
| Poção em estoque | Efeito ativo | O jogador lança na luta (início do próximo turno) |
| Efeito ativo | Expirado | Passam os turnos de duração, ou a luta acaba |
| Tônico de Reparo | Aplicado | No turno do lançamento (efeito instantâneo) |

### Interactions with Other Systems

| Sistema | Entra | Sai |
|---|---|---|
| Estações | Liberação do dia; nível N1 a N3 | — |
| Terminal | O Shopping vende os ingredientes; a Manutenção gasta os pontos | Estoque |
| Arena | Lançamento do jogador durante a luta | Efeito na Vida, Resistência ou Força da criatura |
| Criatura | Vida máxima, Resistência e Força | Valores temporários |
| Forja (`forja.md`) | — | Sem fluxo direto: as duas estações compartilham o Shopping (abas Ingredientes e Materiais); drops de inimigos só viram matéria-prima da Forja |

## Edge Cases

- **Se o jogador lança o Tônico de Reparo com a Vida cheia:** a poção é consumida e conta no limite de lançamentos, mas a Vida continua no máximo.
- **Se o Reparo curaria acima do máximo:** a cura é tampada na Vida máxima.
- **Se a poção é lançada quando a criatura está a um revide da morte:** ela entra no início do próximo turno, antes dos golpes, então a cura pode evitar a morte no revide daquele turno. Se a luta já terminou, o lançamento é recusado.
- **Se o jogador clica numa poção com a luta pausada:** o botão fica desabilitado, com o motivo "pausada".
- **Se o jogador clica duas vezes seguidas na mesma poção:** o primeiro clique lança. O segundo só conta se o limite permitir (N2) e houver outra unidade em estoque; senão é recusado com "limite de lançamentos".
- **Se o jogador lança uma poção temporária com o mesmo efeito ainda ativo (N2):** a duração é renovada e o efeito não acumula.
- **Se o jogador lança Fúria com a runa Instável:** a Fúria multiplica a Força da criatura por 1,5 e a runa multiplica o golpe depois (×0,4 a ×1,8).
- **Se o efeito de Resistência torna o dano de um inimigo menor que 1:** o dano mínimo de 1 continua valendo (regra de Inimigos).
- **Se o jogador usa "Pular" com poções em estoque:** nada é lançado e as poções ficam no estoque.
- **Se faltam ingredientes para uma receita:** a estação mostra o que falta ("falta 1 Bile Cinzenta") e fabricar fica desabilitado.
- **Se o jogador fabrica no N3:** cada receita rende 2 poções pelo custo de uma, e as duas vão ao estoque.
- **Se o jogador refaz o dia depois do balanço:** o estoque de poções e ingredientes e o nível da estação voltam ao instantâneo do início do dia.
- **Se o dia é anterior ao Dia 3:** a estação não existe, o Shopping não lista ingredientes e a Arena não mostra botões de poção.

## Dependencies

| Sistema | Direção | Natureza | Interface |
|---|---|---|---|
| Estações (`estacoes.md`) | Depende | Hard | Liberação no Dia 3 e níveis N1 a N3 |
| Terminal (`terminal.md`) | Depende | Hard | O Shopping vende os ingredientes; a Manutenção gasta os pontos |
| Arena (`arena.md`) | Depende | Hard | O lançamento acontece durante a luta, no início do próximo turno |
| Criatura (`criatura.md`) | Depende | Hard | Vida máxima, Resistência e Força que as poções alteram |
| Inimigos (`inimigos.md`) | Depende | Soft | O dano mínimo de 1 limita o efeito da Resistência |
| Forja (`forja.md`) | Relacionada | Soft | Compartilha o Shopping; sem fluxo direto |

**Bidirecionalidade:** `arena.md`, `estacoes.md`, `terminal.md`, `criatura.md`, `inimigos.md` e `forja.md` já listam a Alquimia.

## Visual/Audio Requirements

- **Visual:** a estação é um alambique de cobre com frascos e um caldeirão. Cada poção tem um frasco de cor própria: Reparo verde, Ferro cinza-azulado, Fúria vermelho. Na Arena, o frasco lançado cruza o quadro até a criatura em um arco curto e estoura em uma nuvem da mesma cor. Um ícone de efeito (gota, escudo, chama) fica sobre a barra da criatura enquanto durar, com a contagem de turnos restantes. A cura mostra "+40" em verde.
- **Áudio (a definir com o diretor de áudio):** vidro quebrando e borbulhar. No protótipo nenhum som é obrigatório.
- 📌 **Asset Spec:** depois que a art bible for aprovada, rode `/asset-spec system:alquimia`.

## Game Feel

- O clique no botão da poção responde no mesmo quadro: o botão "dispara" e o frasco sai. O efeito entra no início do próximo turno (no máximo 0,6 s depois, a 1x).
- O botão mostra o limite restante ("1/1", "0/1") e fica desabilitado depois do limite, com o motivo escrito.
- Fabricar é instantâneo, sem animação de espera.

## UI Requirements

- **Estação:** lista das 3 receitas com o custo em ingredientes, o estoque de cada ingrediente e o botão "Fabricar"; a receita sem ingrediente fica desabilitada com o que falta.
- **Arena:** barra de poções embaixo, um botão por poção em estoque (ícone, nome, quantidade), com atalhos 1, 2 e 3.
- **Shopping:** nova aba "Ingredientes" a partir do Dia 3.
- 📌 **UX Flag — Alquimia:** na pré-produção, rode `/ux-design` para a tela da estação e a barra de poções da Arena.

## Cross-References

| Documento | Elemento referenciado | Natureza |
|---|---|---|
| `arena.md` | Lançamento na luta; regra 9 e estados atualizados | Fluxo |
| `estacoes.md` | Liberação no Dia 3; níveis; "uma criatura em espera" | Regra |
| `terminal.md` | O Shopping vende ingredientes; a Manutenção gasta pontos | Fluxo |
| `criatura.md` | Vida, Resistência e Força afetadas | Dado de entrada |
| `inimigos.md` | Dano mínimo 1 | Regra |

## Acceptance Criteria

> Formulas não foi autoria neste tier (minimal): os valores estão nas Core Rules e os critérios os cobrem daí.

1. **GIVEN** o Dia 2, **WHEN** o pátio abre, **THEN** a Alquimia não aparece e o Shopping não lista ingredientes.
2. **GIVEN** o início do Dia 3, **WHEN** o dia abre, **THEN** a Alquimia aparece no pátio e o Shopping lista Pó de Osso (5) e Bile Cinzenta (5).
3. **GIVEN** 2 Pó de Osso em estoque, **WHEN** o jogador fabrica o Tônico de Reparo, **THEN** os 2 saem do estoque e entra 1 Tônico.
4. **GIVEN** 1 Pó de Osso e 1 Bile, **WHEN** o jogador fabrica o Elixir de Ferro, **THEN** os dois saem e entra 1 Elixir.
5. **GIVEN** 1 Bile em estoque, **WHEN** o jogador abre a receita da Fúria, **THEN** fabricar está desabilitado com "falta 1 Bile Cinzenta".
6. **GIVEN** o N3, **WHEN** o jogador fabrica uma receita, **THEN** entram 2 poções e só os ingredientes de uma receita saem.
7. **GIVEN** a luta em andamento e 1 Tônico em estoque, **WHEN** o jogador o lança com a Vida em 30 de 100, **THEN** no início do próximo turno a Vida é 70 e o Tônico sai do estoque.
8. **GIVEN** a Vida em 90 de 100, **WHEN** o Tônico é lançado, **THEN** a Vida fica em 100.
9. **GIVEN** a luta em andamento, **WHEN** o jogador lança o Elixir de Ferro, **THEN** a Resistência da criatura sobe 3 por 6 turnos e volta ao valor normal no 7º turno.
10. **GIVEN** Força 10 e o Frasco de Fúria lançado, **WHEN** o golpe seguinte é calculado, **THEN** a Força usada é 15, por 5 turnos.
11. **GIVEN** o N1, **WHEN** os três efeitos são lançados, **THEN** a cura é 50, a Resistência +4 e a Força +62,5%.
12. **GIVEN** o limite de 1 lançamento, **WHEN** o jogador tenta o segundo, **THEN** é recusado com "limite de lançamentos" e a poção fica no estoque.
13. **GIVEN** o N2, **WHEN** o jogador lança 2 poções, **THEN** as duas valem e a terceira é recusada.
14. **GIVEN** a luta pausada, **WHEN** o jogador clica numa poção, **THEN** o botão está desabilitado e nada é consumido.
15. **GIVEN** poções em estoque e o jogador usa "Pular", **WHEN** a luta é resolvida, **THEN** nenhuma é consumida.
16. **GIVEN** uma poção não lançada, **WHEN** a luta termina, **THEN** ela continua no estoque na rodada seguinte.
17. **GIVEN** o Frasco de Fúria lançado duas vezes com o efeito ativo (N2), **WHEN** o segundo é lançado, **THEN** a duração volta a 5 turnos e o bônus continua +50%.
18. **GIVEN** a Alquimia, **WHEN** o jogador a usa, **THEN** não aparece minigame.

## Open Questions

| # | Pergunta | Dono | Quando |
|---|---|---|---|
| 1 | Os custos das receitas (10 cada) cabem no budget de 100 com 5 rodadas? | Diretor do jogo | Depois de jogar o Dia 3 |
| 2 | Poções com efeito em inimigos (veneno, lentidão) | Diretor do jogo | Quando a Forja ou novos dias forem projetados |
| 3 | ~~Ingredientes vindos de drops dos inimigos~~ Resolvida: os drops viram só matéria-prima da Forja; os ingredientes continuam só do Shopping | Diretor do jogo | Resolvida |
| 4 | Receitas que combinam ingredientes e descobrem efeitos | Diretor do jogo | Pós-MVP |
| 5 | Lançar durante a pausa: hoje é recusado para manter o tempo real | Diretor do jogo | Se o playtest mostrar frustração |
| 6 | O limite de 1 lançamento por luta (2 no N2) vale a pena em lutas curtas? | Diretor do jogo | Depois de jogar o Dia 3 |
