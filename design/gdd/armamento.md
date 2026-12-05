# Armamento

> **Status**: Designed (pendente de review)
> **Author**: usuário + Claude
> **Last Updated**: 2026-12-03
> **Last Verified**: 2026-12-03
> **Implements Pillar**: (sem pillars definidos; vem do brief: monster building com risco real antes da arena)

## Summary

O Armamento equipa a criatura reanimada com itens numéricos (dano, vida, resistência) e é o ajuste final do build antes da Arena. Liberado no Dia 2, ganha um segundo encaixe e mais efeito com as melhorias de estação.

> **Quick reference** — Layer: `Feature` · Priority: `MVP` · Key deps: `Criatura, Estações, Terminal (Shopping), Arena` *(Layer e Priority inferidos do brief, sem systems index)*

## Overview

O Armamento é a estação, liberada pela Empresa no Dia 2, onde o jogador equipa a criatura já reanimada. Ele é a **camada final de ajuste do build**: depois de escolher partes e runa, o jogador gasta verba em equipamento (Lâmina, Placa) para corrigir o que a leitura da onda pede, como mais dano contra um inimigo resistente ou mais vida contra uma onda pesada. O equipamento é só numérico (dano, vida e resistência), sem habilidades próprias, e sai do estoque ao ser equipado. Melhorias de 3 níveis aumentam o efeito, abrem um segundo encaixe e dão resistência. O jogador sente que **dá o último retoque numa criatura que já é dele**: pouco, caro e decisivo no limite.

## Detailed Design

### Core Rules

1. **Liberação:** o Armamento chega no Dia 2 (`unlock_arm`). Antes disso não existe encaixe de equipamento, e o Shopping não vende Lâmina nem Placa. O equipamento só é equipado aqui, nunca na Junção nem na Ressurreição. Linha de produção: Junção → Ressurreição → **Armamento** → Arena.
2. **Uso:** só com uma criatura reanimada (vinda da Ressurreição) e ainda não enviada à Arena. A estação mostra a criatura, os encaixes e os equipamentos em estoque. Há **uma criatura em espera por vez**, como nas outras estações.
3. **Encaixes:** 1 encaixe de equipamento; **2 a partir do N2** da estação. Itens iguais ou diferentes podem ocupar os dois.
4. **Equipar:** o jogador escolhe um equipamento do estoque (A/D ou W/S; Enter ou clique). Ele ocupa o primeiro encaixe livre e **sai do estoque**. É **definitivo**: não há como desequipar nem trocar; o item some com a criatura depois da luta, vença ou perca.
5. **Catálogo do MVP:** só os dois itens atuais **no Shopping**. A Forja (`forja.md`) acrescenta 4 equipamentos próprios (Lâmina Afiada, Placa Reforçada, Escudo de Ferro e Amuleto Elemental), que chegam ao estoque e são equipados aqui como os demais.
   - **Lâmina Enferrujada:** +3 de Força, custo 20.
   - **Placa de Ferro:** +30 de Vida, custo 20.
6. **Soma de status:** o equipamento soma ao corpo já montado (fórmula única em `criatura.md`, regra 2, passo 3): para cada item e cada atributo (Vida, Força e Resistência), `valor_item = round(valor_base × m)`, com `m = 1 + up_arm_eff` (0,2 a partir do N1; 1,0 antes). Itens forjados chegam com o efeito do N3 da Forja já gravado (`forja.md`); o `m` do Armamento vem depois dele. O N3 do Armamento soma ainda `up_arm_res` (+1) de Resistência por item equipado (`eqr`). Os multiplicadores da Junção e do minigame valem só para o corpo, nunca para o equipamento. `m`, `eqb` e `eqr` são lidos do nível da estação quando a criatura vai à Arena.
7. **Melhorias da estação** (pontos em Manutenção de Bancadas, custo 1/2/3, acumulativas):
   - **N1:** +20% no efeito de cada equipamento (`up_arm_eff`).
   - **N2:** segundo encaixe de equipamento.
   - **N3:** +1 de Resistência por equipamento equipado (`up_arm_res`, provisório).
8. **Sem minigame e sem tempo:** equipar é instantâneo. A tela fecha quando o último encaixe disponível é preenchido, ou com Esc.
9. **Sem equipamento é válido:** a criatura pode ir à Arena sem nenhum.
10. **O jogador não pode:** equipar sem criatura, equipar além dos encaixes, devolver o item ao estoque, nem comprar equipamento no Armamento (a compra é só no Shopping).

### States and Transitions

| Estado | Vai para | Quando |
|---|---|---|
| Indisponível | Disponível | O dia chega ao Dia 2 (`unlock_arm`) |
| Disponível, sem criatura | Equipando | Chega uma criatura da Ressurreição |
| Equipando | Equipando | Equipa um item e ainda há encaixe livre (N2) |
| Equipando | Pronta | Todos os encaixes preenchidos, ou o jogador sai com Esc |
| Pronta | Disponível, sem criatura | A criatura é enviada à Arena |

### Interactions with Other Systems

| Sistema | Entra | Sai |
|---|---|---|
| Criatura | A criatura reanimada e seus encaixes | Criatura com `eq`/`eq2` e bônus `eqb`, `eqr` |
| Estações | Nível da estação (N1 a N3) e a liberação do dia | — |
| Terminal | O Shopping vende os equipamentos; a Manutenção gasta os pontos | Estoque |
| Arena | — | Status finais da criatura, com o equipamento |
| Forja (`forja.md`) | O equipamento forjado no estoque | O item é equipado como os demais |

## Edge Cases

- **Se o jogador abre o Armamento sem criatura:** a estação mostra "falta criatura reanimada" e equipar fica desabilitado.
- **Se não há equipamento em estoque:** a lista mostra só "nenhum" e a mensagem "escolha um equipamento do estoque". O jogador pode sair sem equipar.
- **Se a criatura já tem todos os encaixes preenchidos:** equipar é recusado com "a criatura já está equipada".
- **Se o jogador sobe o Armamento para o N2 com uma criatura já equipada em 1 encaixe:** o segundo encaixe passa a valer na hora. A Manutenção só abre fora da luta, então a criatura ainda não foi à Arena.
- **Se o jogador melhora o N1 ou o N3 com a criatura já equipada:** os bônus (+20% e +1 de Resistência) são lidos do nível da estação quando a criatura vai à Arena, então valem para o equipamento já equipado. *(O protótipo grava o bônus na hora de equipar: ajustar, ver Open Questions.)*
- **Se a criatura vai à Arena sem passar pelo Armamento:** vale. O equipamento é opcional.
- **Se o dia é o Dia 1 (Armamento não liberado):** o pátio não mostra a estação, o Shopping não lista equipamento e a criatura não tem encaixe de equipamento.
- **Se o dia termina com equipamento no estoque:** ele permanece no estoque para o dia seguinte (regra do estoque em `criatura.md`, regra 11); só o item já equipado some com a criatura.
- **Se o jogador equipa uma Lâmina e perde a luta:** o item é perdido junto com a criatura; não há reembolso.
- **Se dois itens iguais são equipados com o N1 ativo:** cada um recebe os 20% separadamente e é arredondado por item (Lâmina: 3 → 4; duas dão +8).
- **Se o jogador refaz o dia depois do balanço:** estoque e níveis voltam ao instantâneo do início do dia, então os equipamentos comprados no dia refeito somem junto.
- **Se a Planta move o Armamento e o caminho até ele ficaria bloqueado:** a posição é recusada (regra de Estações), então o Armamento continua alcançável.

## Dependencies

| Sistema | Direção | Natureza | Interface |
|---|---|---|---|
| Criatura (`criatura.md`) | Depende | Hard | Recebe a criatura reanimada e seus encaixes; devolve `eq`/`eq2` e os bônus |
| Estações (`estacoes.md`) | Depende | Hard | Liberação no Dia 2, níveis N1 a N3 e a regra "uma criatura em espera" |
| Terminal (`terminal.md`) | Depende | Hard | O Shopping vende o equipamento; a Manutenção gasta os pontos |
| Arena (`arena.md`) | Dependente | Hard | Recebe a criatura com o equipamento já somado |
| Forja (`forja.md`) | Dependente | Hard | O equipamento forjado entra no estoque e é equipado aqui |

**Bidirecionalidade:** `criatura.md`, `estacoes.md`, `terminal.md`, `arena.md` e `forja.md` já listam o Armamento.

## Visual/Audio Requirements

- **Visual:** a estação é uma bancada de ferro com ganchos de armas e uma placa. Na tela, a criatura aparece de corpo inteiro com os encaixes (1 ou 2) e a lista de equipamentos em estoque, com ícone, nome e efeito (+3 Força, +30 Vida). Ao equipar, a lâmina aparece na mão e a placa no peito da criatura, e os status somados mudam na hora, com o número alterado destacado em dourado.
- **Áudio (a definir com o diretor de áudio):** som metálico de encaixe ao equipar. No protótipo nenhum som é obrigatório.
- 📌 **Asset Spec:** depois que a art bible for aprovada, rode `/asset-spec system:armamento`.

## Game Feel

- Equipar é instantâneo, no mesmo quadro do Enter ou do clique, sem diálogo de confirmação (a decisão já é definitiva e o estoque mostra o que sai).
- A pré-visualização mostra os status antes e depois de equipar o item selecionado, para o jogador ver o ganho antes de gastar o item.
- A tela fecha sozinha quando o último encaixe é preenchido.

## UI Requirements

- Tela única: criatura e encaixes à esquerda, lista de equipamentos em estoque à direita, status somados e "próximo nível" da estação embaixo.
- Atalhos: A/D ou W/S escolhem, Enter equipa, Esc sai; o clique equivale.
- Mensagens de recusa escritas na tela ("falta criatura reanimada", "a criatura já está equipada", "escolha um equipamento do estoque").
- 📌 **UX Flag — Armamento:** na pré-produção, rode `/ux-design` para esta tela antes de escrever os epics.

## Cross-References

| Documento | Elemento referenciado | Natureza |
|---|---|---|
| `criatura.md` | Encaixe de equipamento e soma de status | Dado de entrada |
| `estacoes.md` | Liberação no Dia 2; níveis N1 a N3 (`up_arm_*`) | Regra |
| `terminal.md` | Shopping (compra) e Manutenção (pontos) | Fluxo |
| `arena.md` | Recebe a criatura equipada | Fluxo |

## Acceptance Criteria

> Formulas não foi autoria neste tier (minimal): os valores estão nas Core Rules e os critérios os cobrem daí.

1. **GIVEN** o Dia 1, **WHEN** o pátio abre, **THEN** o Armamento não aparece, o Shopping não lista equipamento e nenhuma tela oferece encaixe de equipamento.
2. **GIVEN** o início do Dia 2, **WHEN** o dia abre, **THEN** o Armamento aparece no pátio e o Shopping lista Lâmina e Placa.
3. **GIVEN** o Armamento sem criatura, **WHEN** o jogador abre a estação, **THEN** equipar está desabilitado com "falta criatura reanimada".
4. **GIVEN** criatura reanimada e 1 Lâmina em estoque, **WHEN** o jogador equipa, **THEN** o estoque cai em 1 e a Força da criatura sobe 3.
5. **GIVEN** criatura com a Placa equipada, **WHEN** a criatura é vista na Arena, **THEN** a Vida soma +30.
6. **GIVEN** o N0 e uma criatura com 1 item equipado, **WHEN** o jogador tenta equipar outro, **THEN** é recusado com "a criatura já está equipada" e o estoque não muda.
7. **GIVEN** o N2, **WHEN** o jogador equipa duas Lâminas, **THEN** as duas ocupam os dois encaixes e a Força sobe 6.
8. **GIVEN** o N1 e uma Lâmina equipada, **WHEN** a criatura vai à Arena, **THEN** a Força sobe 4 (`round(3 × 1,2)`).
9. **GIVEN** o N1 e uma Placa equipada, **WHEN** a criatura vai à Arena, **THEN** a Vida sobe 36 (`round(30 × 1,2)`).
10. **GIVEN** o N3 e uma Lâmina equipada, **WHEN** a criatura vai à Arena, **THEN** a Resistência sobe 1; com duas equipadas, sobe 2.
10a. **GIVEN** o N1 do Armamento e um Escudo de Ferro forjado (+4 Resistência, sem N3 da Forja) equipado, **WHEN** a criatura vai à Arena, **THEN** a Resistência sobe `round(4 × 1,2) = 5`.
11. **GIVEN** um equipamento equipado e a luta resolvida, **WHEN** a próxima rodada começa, **THEN** o item não existe mais (nem no estoque nem na criatura).
12. **GIVEN** nenhum equipamento equipado, **WHEN** a criatura é enviada à Arena, **THEN** a luta começa normalmente.
13. **GIVEN** o Armamento aberto, **WHEN** o jogador procura comprar equipamento, **THEN** não há compra na estação (só no Shopping).
14. **GIVEN** o Armamento, **WHEN** o jogador o usa, **THEN** não aparece minigame.

## Open Questions

| # | Pergunta | Dono | Quando |
|---|---|---|---|
| 1 | O protótipo grava os bônus N1 e N3 ao equipar; o GDD pede lê-los ao enviar à Arena | Diretor do jogo | Próxima iteração do Armamento |
| 2 | O N3 (+1 Resistência por item) é pouco? Alternativa: item de resistência no catálogo | Diretor do jogo | Depois de jogar o Dia 2 |
| 3 | Equipamentos com habilidades próprias (gatilhos) | Diretor do jogo | Quando a Forja for projetada |
| 4 | Poder desfazer o equipamento antes da luta | Diretor do jogo | Se o playtest mostrar frustração |
| 5 | ~~Mais itens no catálogo~~ Resolvida em `forja.md`: 4 equipamentos forjados (Lâmina Afiada, Placa Reforçada, Escudo de Ferro, Amuleto Elemental) | Diretor do jogo | Resolvida |
