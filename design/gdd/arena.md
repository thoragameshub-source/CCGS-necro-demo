# Arena

> **Status**: Designed (pendente de review)
> **Author**: usuário + Claude
> **Last Updated**: 2026-12-03
> **Last Verified**: 2026-12-03
> **Implements Pillar**: (sem pillars definidos; vem do brief: monster building com risco real antes da arena)

## Summary

A Arena resolve sozinha, por turnos de 0,6 s, a luta da criatura montada contra uma onda de 3 inimigos; o jogador assiste (pausa e velocidade) e, depois da Alquimia, lança poções. Cada rodada devolve resultado, abates, retorno em moedas e 1 ponto de melhoria por vitória.

> **Quick reference** — Layer: `Foundation` · Priority: `MVP` · Key deps: `Criatura, Inimigos, Estações` *(Layer e Priority inferidos do brief, sem systems index)*

## Overview

A Arena é o palco onde a criatura montada luta sozinha contra uma onda de três inimigos por rodada. A luta é automática e por turnos (0,6 s): a criatura e o primeiro inimigo vivo trocam golpes, e as runas disparam habilidades com gatilho. O jogador não controla a luta: decide quase tudo antes (peças, runa, equipamento) e assiste, podendo pausar, ajustar a velocidade e, depois da Alquimia, lançar uma poção. O resultado de cada rodada (vitória ou derrota, abates e retorno em moedas, mais 1 ponto de melhoria por vitória) alimenta a verba, o Relatório e o índice do expediente. A Arena é onde o monster building é posto à prova: sem ela, montar não teria consequência. O jogador sente a tensão de **soltar uma criatura que ele montou e torcer por ela**, e o alívio ou a culpa de um resultado que foi consequência da própria escolha. A Alquimia (poções lançadas pelo jogador) já faz parte da luta; apostas ficam como gancho futuro.

## Detailed Design

### Core Rules

1. **Entrada:** a luta só começa com uma criatura reanimada e a onda do dia/rodada (3 inimigos, definida por Inimigos). O jogador abre a Arena e confirma (Enter ou clique). Sem criatura, a Arena só mostra a onda e não deixa iniciar.
2. **Turno** (0,6 s, `tick`): ordem fixa, sem iniciativa sorteada. Os valores dos gatilhos das runas (Fogo 8, Gelo N=3, Sombra 30% e cura 25) são da tabela de runas em `criatura.md`; esta seção só define quando eles rodam.
   0. **Poção:** se o jogador lançou uma poção desde o turno anterior, o efeito entra agora, antes de qualquer golpe (`alquimia.md`), e o lançamento fica registrado com o número do turno.
   1. No turno 1, a runa de Fogo golpeia o primeiro inimigo vivo (gatilho de início): dano = `max(1, round(8 × eficácia do Fogo contra aquele inimigo) − Resistência do inimigo)`.
   2. A criatura golpeia o **primeiro inimigo vivo**: dano = `max(1, round(Força × eficácia) − Resistência)` (regras de Inimigos). A runa Instável multiplica a Força do golpe (×0,4 a ×1,8).
   3. Se não resta inimigo vivo, a luta termina em **vitória**.
   4. O inimigo golpeado, se vivo, revida: dano = `max(1, Força − (Resistência da criatura + passiva contra o tipo do ataque))`. Só o primeiro inimigo vivo ataca; os outros esperam. Com runa de Gelo, no turno múltiplo de N (3) ele **não revida**.
   5. Se a Vida da criatura chega a 0, a luta termina em **derrota**.
   6. Runa de Sombra: uma vez por luta, com Vida a 30% ou menos, cura 25 (tampado na Vida máxima).
3. **Sem teto de turnos:** todo golpe causa pelo menos 1, então a luta sempre termina.
4. **Pausa e velocidade:** Espaço pausa e retoma; 1x/2x/4x (botões, ou ←/→ no teclado) divide o turno pelo fator; "Pular" resolve o resto da luta de uma vez. Só muda o ritmo: sem lançamentos do jogador, o resultado é o mesmo, pois o `rng` semeado é consumido na mesma ordem. Com poções, o resultado depende do turno em que cada lançamento entrou (registrado no passo 0); a mesma sequência de lançamentos por turno repete a luta.
5. **Fim da luta:** tela de resultado com vitória ou derrota, abates e retorno. O jogador confirma e a criatura é consumida (vitória ou derrota).
6. **Retorno:** `round((abates × 15 + (vitória ? 20 : 0)) × retorno da runa)`. O retorno da runa vem da Criatura (mais o bônus da Ressurreição).
7. **Drops e blueprint** (Forja, `forja.md`): cada abate solta 1 matéria-prima do tipo do inimigo (vale mesmo numa derrota); vencer a 5ª rodada do dia entrega 1 blueprint.
8. **Vitória:** soma o retorno, +1 ponto de melhoria e índice +2. **Derrota:** soma só o retorno parcial dos abates (sem bônus de vitória), sem ponto, índice −1.
9. **Registro:** cada luta grava a linha da rodada (nomes dos inimigos, resultado, abates, retorno), lida pelo Relatório.
10. **O jogador só age lançando poções** (Alquimia, `alquimia.md`: 1 por luta, 2 no N2; só com a luta em andamento, nunca pausada) e não abre o terminal nem estações durante a luta (`terminal.md` regra 1). Apostas são gancho, fora do MVP.

### States and Transitions

| Estado | Vai para | Quando |
|---|---|---|
| Aguardando | Em luta | Criatura pronta e o jogador confirma |
| Em luta | Pausada | Espaço |
| Em luta | Em luta | O jogador lança uma poção (efeito no início do próximo turno) |
| Pausada | Em luta | Espaço |
| Em luta | Resolvida | Todos os inimigos caem (vitória) ou a Vida da criatura chega a 0 (derrota) |
| Resolvida | Aguardando | O jogador confirma o resultado (retorno, ponto, registro, nova onda) |

### Interactions with Other Systems

| Sistema | Entra | Sai |
|---|---|---|
| Criatura | Stats, tipo, runa, passivas e bônus de Estações (`hb`, `eqb`, `eqr`, `rmin`, `rb`, `rq`) | A criatura é consumida |
| Inimigos | Onda de 3, seus stats e a eficácia por tipo | Abates |
| Estações | Criatura vinda da Ressurreição | +1 ponto por vitória; Manutenção só fora da luta |
| Terminal | Linha da rodada para o Relatório | Verba e índice atualizados |
| Expediente | Rodada incrementada | Cota |

## Edge Cases

- **Se a runa de Fogo mata o primeiro inimigo no turno 1:** o próximo inimigo vivo vira o alvo do golpe da criatura naquele turno. Se não sobrou ninguém, a luta termina em vitória na hora.
- **Se o golpe da criatura mata o último inimigo:** a luta termina em vitória antes de qualquer revide. O abate da runa de Fogo conta para o retorno.
- **Se a Vida da criatura chega a 0 num revide:** a luta termina em derrota. A cura da runa de Sombra vem depois da checagem de morte, então não salva uma criatura que já chegou a 0.
- **Se o revide deixa a criatura em 30% ou menos, mas acima de 0:** a runa de Sombra cura 25 uma vez, no mesmo turno, tampado na Vida máxima. Nunca dispara uma segunda vez.
- **Se a Resistência do inimigo supera o dano do golpe:** o golpe ainda causa 1 (regra de Inimigos). Nenhum inimigo é invulnerável e a luta sempre termina.
- **Se o turno da runa de Gelo (múltiplo de 3) é o turno em que o primeiro inimigo cai:** não há revide de qualquer forma. A contagem segue o número do turno da luta, não o inimigo.
- **Se o jogador pausa durante a luta:** o tempo para, inclusive os números flutuantes e os brilhos. "Pular" durante a pausa resolve a luta. Com a tela de resultado aberta, pausa e velocidade não fazem nada.
- **Se a velocidade é 4x e um quadro cobre vários turnos:** todos são resolvidos em ordem dentro do mesmo quadro, com o mesmo resultado de 1x.
- **Se o jogador confirma o resultado:** a criatura é consumida e uma nova onda é gerada para a próxima rodada. Confirmar duas vezes seguidas não coleta duas vezes (o segundo Enter é ignorado).
- **Se o jogador fecha ou recarrega a página no meio da luta:** não há save no MVP; a luta se perde junto com o estado do dia e a criatura não é recuperada.
- **Se a rodada jogada foi a última do dia (5/5):** ao confirmar, o jogador volta ao pátio com a mensagem "Cota cumprida". A Junção e o Shopping recusam novo trabalho, então não sobra criatura para chegar à Arena.
- **Se o jogador abre a Arena sem criatura:** ela mostra a onda e a mensagem "sem criatura pronta"; Enter não faz nada.
- **Se um ponto de vitória e um refazer do dia acontecem juntos:** o refazer restaura pontos, níveis e posições do instantâneo do início do dia, então o ponto de um dia refeito não é mantido.

## Dependencies

| Sistema | Direção | Natureza | Interface |
|---|---|---|---|
| Criatura (`criatura.md`) | Depende | Hard | Recebe stats, tipo, runa, passivas e bônus de Estações; consome a criatura |
| Inimigos (`inimigos.md`) | Depende | Hard | Recebe a onda de 3, seus stats e a tabela de eficácia |
| Estações (`estacoes.md`) | Depende | Hard | A criatura vem da Ressurreição; a Arena devolve +1 ponto por vitória |
| Armamento (`armamento.md`) | Depende | Hard | Recebe a criatura já equipada, com os bônus `eqb` e `eqr` somados |
| Expediente *(sem GDD)* | Depende | Hard | Conta rodadas, cota, verba e índice (+2 vitória, −1 derrota) |
| Terminal (`terminal.md`) | Dependente | Soft | O Relatório lê a linha de cada rodada; o Shopping recusa compra após a última rodada |
| Alquimia (`alquimia.md`) | Dependente | Hard | O jogador lança poções durante a luta (cura, Resistência, Força) |
| Forja (`forja.md`) | Dependente | Hard | Cada abate solta 1 matéria-prima e a vitória da 5ª rodada entrega 1 blueprint (regra 7) |

**Bidirecionalidade:** `criatura.md`, `inimigos.md`, `estacoes.md`, `terminal.md`, `alquimia.md`, `armamento.md` e `forja.md` já listam a Arena. O Expediente deve listá-la quando tiver GDD (tier minimal: hoje não tem).

## Visual/Audio Requirements

- **Visual:** a arena redonda gradeada e as duas figuras (criatura à esquerda, inimigos em fila à direita) são desenhadas em canvas, sem emoji. Cada golpe tem brilho curto (0,15 s) no alvo e número flutuante: dano em dourado, eficaz em verde, fraco em cinza, revide em vermelho. Gelo mostra "congelado" em azul e Sombra mostra a cura em roxo ("+25"). As barras de Vida da criatura e de cada inimigo ficam sempre visíveis.
- **Áudio (a definir com o diretor de áudio):** som de golpe por tipo, abate, vitória e derrota, e a fala do Rádio Coach no fim da luta. No protótipo nenhum som é obrigatório.
- 📌 **Asset Spec:** depois que a art bible for aprovada, rode `/asset-spec system:arena`.

## Game Feel

- **Golpe:** o número aparece no mesmo quadro em que o dano é aplicado e sobe por 0,9 s.
- **Ritmo (alvo, a validar em jogo):** 0,6 s por turno a 1x; uma luta de 3 inimigos de 10 a 20 s; a 4x, de 3 a 5 s.
- **Resposta:** Espaço, ←/→, os botões 1x/2x/4x e "Pular" respondem no mesmo quadro, sem animação de transição. Trocar a velocidade nunca reinicia o turno em andamento.
- **Resultado:** a tela de resultado aparece logo após o último golpe e espera o jogador (nada confirma sozinho).

## UI Requirements

- Tela da Arena em 3 estados: **Aguardando** (onda com stats e vulnerabilidades; "Soltar a criatura"), **Em luta** (figuras, barras, log da última ação, botões Pausa, 1x, 2x, 4x, Pular e, depois da Alquimia, os botões das poções em estoque) e **Resolvida** (vitória ou derrota, abates, retorno, ponto, linha de drops por matéria-prima e, na vitória da 5ª rodada, linha de blueprint; botão "Coletar", com Enter como atalho).
- Atalhos: Enter confirma, Espaço pausa, ←/→ mudam a velocidade (1x, 2x, 4x), 1, 2 e 3 lançam as poções (`alquimia.md`), Esc sai só em Aguardando. Toda ação tem botão com alvo de pelo menos 40×40 lógicos; em toque, "Pular" pede um segundo toque ("Confirmar?"), pois é irreversível.
- A tela mostra o tipo da criatura e a eficácia contra cada inimigo, para o jogador conferir a leitura que fez no dossiê.
- **Spec de UX:** `design/ux/arena.md` (toque e paisagem, estados, atalhos, critérios de aceitação).

## Cross-References

| Documento | Elemento referenciado | Natureza |
|---|---|---|
| `criatura.md` | Stats, tipo, runas e gatilhos, retorno da runa | Dado de entrada |
| `inimigos.md` | Onda de 3, fórmula de dano, eficácia, valor de abate (15) | Dado de entrada |
| `estacoes.md` | A Ressurreição entrega a criatura; +1 ponto por vitória (`pts_win`) | Fluxo |
| `terminal.md` | O Relatório lê a linha da rodada; o Shopping recusa após a última rodada | Fluxo |

## Acceptance Criteria

> Formulas não foi autoria neste tier (minimal): os valores estão nas Core Rules e os critérios os cobrem daí.

1. **GIVEN** uma criatura reanimada e uma onda de 3 inimigos, **WHEN** o jogador abre a Arena e aperta Enter, **THEN** a luta começa e o primeiro turno ocorre 0,6 s depois.
2. **GIVEN** a Arena sem criatura, **WHEN** o jogador aperta Enter, **THEN** nada acontece e aparece "sem criatura pronta".
3. **GIVEN** criatura Físico (Força 12) contra inimigo com Resistência 2 e vulnerabilidade normal, **WHEN** o turno resolve, **THEN** o golpe causa 10.
4. **GIVEN** um golpe que daria 0 ou menos, **WHEN** o turno resolve, **THEN** causa 1.
5. **GIVEN** só o primeiro inimigo vivo ataca, **WHEN** a criatura o golpeia e ele sobrevive, **THEN** só ele revida e o dano usa `max(1, Força − (Resistência + passiva))`.
6. **GIVEN** runa de Fogo contra um Caçador (fraco a Fogo, Resistência 0), **WHEN** começa a luta, **THEN** o turno 1 tem um golpe do Fogo de `round(8 × 1,5) − 0 = 12` no primeiro inimigo antes do golpe normal; contra um Brutamontes (Resistência 2, normal a Fogo) o golpe é 6.
7. **GIVEN** runa de Gelo, **WHEN** chega o turno 3, 6, 9…, **THEN** o inimigo vivo não revida.
8. **GIVEN** runa de Sombra e Vida a 30% ou menos, **WHEN** o revide termina e a criatura está viva, **THEN** cura 25 uma única vez e a Vida não passa do máximo.
9. **GIVEN** a Vida da criatura em 0 após um revide, **WHEN** a runa de Sombra estava disponível, **THEN** a luta termina em derrota sem cura.
10. **GIVEN** o último inimigo cai no golpe da criatura, **WHEN** o turno resolve, **THEN** a luta termina em vitória sem revide.
11. **GIVEN** a luta em andamento, **WHEN** o jogador aperta Espaço, **THEN** nenhum turno ocorre até apertar Espaço de novo.
12. **GIVEN** a mesma semente, a mesma criatura e nenhum lançamento de poção, **WHEN** a luta roda a 1x e a 4x (e com "Pular"), **THEN** o resultado (vitória, abates, retorno) é idêntico. Com lançamentos, a mesma sequência de lançamentos por número de turno repete o resultado.
13. **GIVEN** 2 abates e derrota, runa com retorno 1,0, **WHEN** o jogador confirma, **THEN** soma 30 à verba, sem ponto e com índice −1.
14. **GIVEN** 3 abates e vitória, runa com retorno 1,5, **WHEN** o jogador confirma, **THEN** soma `round((3×15+20)×1,5) = 98`, +1 ponto e índice +2.
15. **GIVEN** a tela de resultado, **WHEN** o jogador aperta Enter duas vezes seguidas, **THEN** o retorno e o ponto são coletados uma vez só.
16. **GIVEN** a luta resolvida, **WHEN** o jogador abre o Relatório, **THEN** a rodada aparece com onda, resultado, abates e retorno.
17. **GIVEN** a 5ª rodada concluída, **WHEN** o jogador confirma, **THEN** volta ao pátio com "Cota cumprida" e a Junção recusa nova montagem.
18. **GIVEN** uma luta com 2 Caçadores e 1 Brutamontes abatidos, **WHEN** a tela de resultado aparece, **THEN** mostra a linha de drops "2 Couro Rachado, 1 Ferro Bruto" e o estoque ganha esses itens ao confirmar.
19. **GIVEN** a vitória da 5ª rodada com blueprints pendentes, **WHEN** a tela de resultado aparece, **THEN** mostra a linha "Blueprint obtido: [item]"; numa rodada que não é a 5ª, ou numa derrota, a linha não aparece.
20. **GIVEN** um lançamento de poção no turno 4, **WHEN** a luta é reexecutada com a mesma semente e o mesmo lançamento, **THEN** o efeito entra no início do turno 5 antes de qualquer golpe, e o resultado é idêntico.

## Open Questions

| # | Pergunta | Dono | Quando |
|---|---|---|---|
| 1 | ~~Poções da Alquimia: como o jogador age na luta~~ Resolvida em `alquimia.md`: lançamento em tempo real, 1 por luta (2 no N2) | Diretor do jogo | Resolvida |
| 2 | Apostas antes da luta: valem a verba arriscada? | Diretor do jogo | Pós-MVP |
| 3 | Action clicks contínuos viram um app do terminal? | Diretor do jogo | Quando as apostas forem projetadas |
| 4 | Inimigos com habilidade ou ação própria além do golpe | Diretor do jogo | Quando as interações na arena crescerem |
| 5 | Mais de uma criatura por rodada (equipes)? | Diretor do jogo | Pós-MVP |
| 6 | ~~Drops dos inimigos para a Forja~~ Resolvida em `forja.md` e `inimigos.md`: 1 por abate, fixo por tipo | Diretor do jogo | Resolvida |
| 7 | Salvar a luta em andamento (recarregar a página) | Diretor do jogo | Quando houver save |
| 8 | Pausa, 1x/2x/4x e "Pular" ainda não existem no protótipo | Diretor do jogo | Próxima iteração da Arena |
