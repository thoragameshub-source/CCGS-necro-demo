# Criatura

> **Status**: Designed (pendente de review)
> **Author**: usuário + Claude
> **Last Updated**: 2026-12-03
> **CD-GDD-ALIGN**: não executado (modo solo)
> **Last Verified**: 2026-12-03
> **Implements Pillar**: (sem pillars definidos; vem do brief: monster building com risco real antes da arena)

## Summary

A criatura é o produto reanimado que o jogador monta na estação Junção com partes de monstros de fantasia (torso, membros, cabeça e sobressalentes), reanima com uma runa na Ressurreição e, depois do Armamento, equipa, e solta sozinha na arena. As partes definem os status; a runa define o tipo e a habilidade, que pode ser eficaz ou fraca contra cada inimigo. É a peça do monster building: sem ela o planejamento antes da arena não teria o que combinar.

> **Quick reference** — Layer: `Foundation` · Priority: `MVP` · Key deps: `Estoque e catálogo, Terminal (Shopping), Expediente; Inimigos (`inimigos.md`) depende dela` *(Layer e Priority inferidos do brief, sem systems index)*

## Overview

A criatura é o produto reanimado que o jogador monta na Junção com partes de monstros de fantasia, reanima com uma runa na Ressurreição e solta sozinha na arena. É a **peça do monster building**. O corpo se monta por **encaixes**: torso, membros superiores, membros inferiores, cabeça e sobressalentes (partes de criaturas místicas). Cada parte dá **status específicos** (e, em algumas, uma passiva simples), então escolher partes diferentes produz builds diferentes. Uma runa ativa a criatura e define o tipo e a habilidade elemental ou física dela; a criatura luta sozinha e se perde depois de cada luta. Sem ela, o planejamento antes da arena não teria o que combinar.

**Fantasia do jogador:** descobrir que a peça certa vira uma build. Cada parte é uma decisão de risco, e a satisfação é ver a combinação montada resolver a onda que veio.

**Hoje (protótipo):** a criatura é um corpo inteiro (Remendado ou Reforçado) mais uma runa e um equipamento, sem encaixes nem habilidades. Este GDD descreve o alvo do MVP.

## Detailed Design

> `game-designer`, `systems-designer`, `art-director` e `narrative-director` não consultados: modo solo. Revisar manualmente antes da produção.

### Core Rules

1. **Encaixes.** Torso (obrigatório), membros superiores, membros inferiores, cabeça e sobressalente (partes de criaturas místicas), todos opcionais, 1 peça cada. Mais **runa** (obrigatória para reanimar, 1, aplicada na Ressurreição) e **equipamento** (opcional, 1 encaixe, 2 a partir do N2 do Armamento; separado das partes; equipado só na estação Armamento, em criatura já reanimada, e só depois que ela é liberada no Dia 2). A **Junção exige só o torso** e produz o corpo montado; a **Ressurreição exige corpo e runa**; o **Armamento** equipa a criatura reanimada; o resto entra se houver estoque. Linha de produção: **Junção → Ressurreição → Armamento → Arena**. A Junção e a Ressurreição nunca têm encaixe de equipamento. *(fluxo definido por `estacoes.md`)*
2. **Status base.** Vida, Força e Resistência. Torso e membros definem a base; cabeça e sobressalente modificam. **Fórmula única do status final**, na ordem em que o jogo a calcula:
   1. `base = soma das partes` (Vida, Força, Resistência).
   2. **Junção** (corpo): `Vida_corpo = round(Vida_base × (1 + up_junc_hp) × (1 + bônus_minigame))` e `Força_corpo = round(Força_base × (1 + bônus_minigame))`. `up_junc_hp` = 0,10 só a partir do N1 da Junção; `bônus_minigame` = 0, 0,05 ou 0,10 (normal, bom, ótimo). A Resistência não é multiplicada. Mínimo 1 em Vida e Força.
   3. **Equipamento** (Armamento): para cada item e cada atributo, `valor_item = round(round(valor_base × (1 + efeito_forja_N3)) × (1 + up_arm_eff))`; o efeito de Forja N3 já vem gravado no item forjado (`forja.md`) e `up_arm_eff` = 0,20 a partir do N1 do Armamento, lido quando a criatura vai à Arena. A Resistência dos itens também recebe o `up_arm_eff`. A cada item equipado soma-se `up_arm_res` (+1) a partir do N3 do Armamento (`eqr`).
   4. `Status_final = status_corpo + soma de valor_item (+ eqr)`.
   5. **Poções** (Alquimia) alteram o resultado só durante a luta, de forma temporária, e não entram aqui.

   Exemplo (N0, minigame normal): Corpo Reforçado (100/10/1) + Garras de Harpia + Elmo de Osso + Lâmina Enferrujada = Vida 110, Força 16, Resistência 2.
3. **Passiva de parte.** Algumas partes têm um modificador fixo sempre ligado, sem gatilho (por exemplo, +1 de resistência contra Fogo). Parte sem passiva só dá status.
4. **Runa.** Ativa a criatura (sem runa, não há criatura). Define o **tipo** (Físico, Fogo, Gelo ou Sombra, *provisório*), uma **habilidade com gatilho automático** e o multiplicador de retorno.
5. **Tipo e eficácia.** O dano da criatura é do tipo da runa. Cada inimigo é eficaz, normal ou fraco contra cada tipo (os multiplicadores moram no GDD de Inimigos). Esta seção só diz que o tipo existe e vem da runa.
6. **Dano recebido** = máx(1, dano do inimigo − Resistência da criatura). O ataque base da criatura usa a Força.
7. **Gatilhos da runa.** No início da luta (turno 1, antes do golpe normal), a cada N turnos ou ao cair abaixo de uma vida. Todos automáticos, resolvidos no turno de 0,6 s. O jogador não age sobre a criatura durante a luta (a única ação do jogador é lançar poções, `alquimia.md`). **Esta tabela é a dona dos valores dos gatilhos**; `arena.md` apenas os executa.
8. **Runas** *(valores provisórios, fonte única `config.js`)*:

   | Runa | Tipo | Custo | Retorno | Gatilho |
   |---|---|---|---|---|
   | Básica | Físico | 10 | ×1,0 | nenhum; dano ×1,0 |
   | Instável | Físico | 20 | ×1,5 | nenhum; dano do golpe ×0,4 a ×1,8 (sorteio com semente) |
   | Fogo | Fogo | 20 | ×1,0 | turno 1: golpe do Fogo no 1º inimigo vivo, base 8, calculado como `max(1, round(8 × eficácia) − Resistência do inimigo)` |
   | Gelo | Gelo | 20 | ×1,0 | a cada 3 turnos (`r4_every`) o inimigo vivo não revida |
   | Sombra | Sombra | 20 | ×1,0 | uma vez por luta, com Vida em 30% ou menos (`r5_low`), cura 25 (`r5_heal`), tampado na Vida máxima |
9. **Catálogo** *(provisório, fonte única `config.js`; cabe em 5 rodadas por dia com o budget de 100)*:

   | Encaixe | Peça | Custo | Vida | Força | Resist. | Passiva |
   |---|---|---|---|---|---|---|
   | Torso | Corpo Remendado | 15 | 70 | 8 | 0 | — |
   | Torso | Corpo Reforçado | 40 | 100 | 10 | 1 | — |
   | Membros sup. | Garras de Harpia | 12 | 0 | 3 | 0 | — |
   | Membros sup. | Braços de Golem | 18 | 10 | 1 | 1 | — |
   | Membros inf. | Patas de Lobo | 10 | 5 | 2 | 0 | — |
   | Membros inf. | Pernas de Golem | 15 | 20 | 0 | 1 | — |
   | Cabeça | Crânio de Cérbero | 12 | 0 | 3 | 0 | — |
   | Cabeça | Elmo de Osso | 12 | 10 | 0 | 1 | — |
   | Sobressalente | Asas de Morcego | 15 | 0 | 2 | 0 | +2 Resistência contra Fogo |
   | Sobressalente | Escamas de Basilisco | 15 | 10 | 0 | 0 | +2 Resistência contra Gelo |

   Equipamento do Shopping: Lâmina Enferrujada (+3 Força, 20) e Placa de Ferro (+30 Vida, 20). Os 4 equipamentos da Forja estão em `forja.md`.
10. **Sem receita dominante.** Nenhuma parte é estritamente melhor que outra do mesmo encaixe: cada uma troca status, custo ou passiva. Se uma build segura vencer todas as ondas, é defeito de design.
11. **Um corpo ou criatura por vez** em espera (Junção, Ressurreição e Armamento); ela se perde depois de cada luta, vencendo ou não. **Regra do estoque:** o estoque (peças, runas, equipamentos, matéria-prima, ingredientes e poções) **persiste entre rodadas e dias**; no fim do dia só o corpo ou a criatura em espera é recolhido pela Empresa. Refazer o dia restaura o estoque do início do dia (regra do Expediente).
12. **Visibilidade.** A Junção e a Ressurreição mostram a soma dos status, o tipo da runa e as passivas, e a próxima onda.

### States and Transitions

| Estado | Vai para | Quando |
|---|---|---|
| Sem criatura | Em montagem | Abre a Junção |
| Em montagem | Corpo montado | Torso escolhido e Enter na Junção |
| Corpo montado | Montada | Runa escolhida e Enter na Ressurreição |
| Em montagem | Sem criatura | Esc, nada é consumido |
| Montada | Em luta | Soltar na arena |
| Em luta | Perdida | Fim da luta (vitória ou derrota) |
| Perdida | Sem criatura | Coleta do retorno |

### Interactions with Other Systems

| Sistema | O que flui | Dono da interface |
|---|---|---|
| Estoque / Shopping | Partes, runas e equipamento saem do estoque ao montar | Estoque |
| Estações (`estacoes.md`) | A Junção escolhe as partes e cria o corpo; a Ressurreição aplica a runa e cria a criatura | Estações |
| Inimigos (`inimigos.md`) | Eficácia de cada tipo contra cada inimigo (×1,5 / ×1,0 / ×0,5) e tipo de ataque dos inimigos | Inimigos |
| Arena | Recebe a criatura montada, resolve a luta | Arena |
| Relatório (terminal) | Lê os status e a runa da criatura em cada rodada | Terminal |

## Edge Cases

> `systems-designer` não consultado: modo solo. Revisar manualmente antes da produção.

- **Se o jogador tentar montar sem torso (Junção) ou reanimar sem corpo ou sem runa (Ressurreição):** a ação é recusada, nada é consumido e a tela escreve o que falta ("falta torso", "falta corpo" ou "falta runa").
- **Se o estoque tiver torso e runa mas a verba for 0:** a montagem funciona; ela consome estoque, não verba.
- **Se o jogador escolher duas peças do mesmo encaixe:** não é possível; trocar a peça de um encaixe substitui a anterior.
- **Se a peça escolhida acabar no estoque enquanto a bancada está aberta:** o encaixe volta para "nenhuma" (ou a próxima disponível, nos obrigatórios) e a tela avisa.
- **Se o estoque tiver duas peças iguais:** a criatura usa uma; a outra continua no estoque.
- **Se a Resistência total for maior ou igual ao dano do inimigo:** o dano recebido é 1 (nunca zero): a criatura nunca é imune.
- **Se a Força total, ou a Vida total, ficar em 0 ou menos por modificadores:** vale o mínimo de 1; a luta sempre avança e sempre termina (os dois lados causam pelo menos 1 por turno).
- **Se um tipo for fraco contra todos os inimigos da onda:** a luta ocorre normalmente, só com dano reduzido (mínimo 1); a derrota é consequência da montagem.
- **Se dois gatilhos da runa dispararem no mesmo turno:** resolvem nesta ordem: início da luta, depois periódico (a cada N turnos), depois por vida baixa.
- **Se o gatilho por vida baixa e o golpe fatal coincidirem:** a criatura morre e o gatilho não dispara.
- **Se o limiar de vida baixa for cruzado mais de uma vez:** o gatilho dispara uma vez por luta.
- **Se a Runa Instável for usada:** a variação de dano usa o gerador aleatório com semente do jogo; a mesma semente e as mesmas escolhas repetem a luta.
- **Se o jogador sair da bancada sem soltar a criatura:** ela fica montada na bancada (a linha continua ocupada e a verba não é "inconclusiva").
- **Se o dia fechar com a criatura montada (encerramento incompleto):** a Empresa recolhe só a criatura ou o corpo em espera, sem retorno; o estoque permanece (regra 11).
- **Se o jogador apertar Esc na bancada durante a montagem:** volta sem consumir nada.

## Dependencies

**A criatura depende de (upstream)**

| Sistema | Tipo | Interface |
|---|---|---|
| Estoque e catálogo de itens | Hard | Partes, runas e equipamentos saem do estoque ao montar; o catálogo traz custos, status, passivas e tipos |
| Terminal (Shopping) | Soft | Abastece o estoque; sem ele a compra fica no depósito do protótipo |
| Expediente | Soft | O fechamento do dia recolhe a criatura montada (encerramento incompleto) |

**Dependem da criatura (downstream)**

| Sistema | Tipo | O que espera |
|---|---|---|
| Inimigos (`inimigos.md`, provisório pendente de review) | Hard | Os tipos (Físico, Fogo, Gelo, Sombra) e os status (Vida, Força, Resistência) para definir eficácia e dano |
| Arena | Hard | Recebe a criatura montada e resolve a luta |
| Estações (`estacoes.md`) | Hard | A Junção cria o corpo e a Ressurreição cria a criatura |
| Armamento (`armamento.md`) | Hard | Equipa a criatura reanimada e devolve `eq`/`eq2`, `eqb` e `eqr` |
| Alquimia (`alquimia.md`) | Soft | As poções alteram Vida, Resistência e Força da criatura durante a luta |
| Forja (`forja.md`) | Soft | Os equipamentos forjados ocupam o encaixe de equipamento |
| Terminal (Relatório e Shopping) | Soft | O Relatório lê status e runa de cada rodada; o Shopping vende as peças |

**Bidirecionalidade:** Terminal, Inimigos, Arena, Estações, Armamento e Alquimia já listam a Criatura. Estoque e Expediente devem listá-la quando tiverem GDD. O tipo de dano é definido aqui e a tabela de eficácia fica em Inimigos: se a lista de tipos mudar, os dois GDDs mudam juntos.

## Visual/Audio Requirements

> `art-director` não consultado: modo solo. Revisar manualmente antes da produção. **NOT SOURCEABLE: não há art bible ainda**; revisar depois de `/art-bible`.

- **Composição:** o corpo se desenha em camadas por encaixe (torso, membros superiores, membros inferiores, cabeça, sobressalente), cada peça com silhueta própria, para que cada build tenha uma aparência diferente.
- **Runa:** brilho no peito na cor do tipo *(provisório: Físico branco, Fogo laranja, Gelo ciano, Sombra violeta)*. O equipamento aparece por cima (lâmina na mão, placa no peito).
- **Feedback na luta:** cada gatilho da runa tem um efeito visível na cor do tipo; o golpe mostra "eficaz" ou "fraco" ao lado do dano.
- **Áudio:** sem som no protótipo; intenção do MVP: som de encaixe ao montar e tom por tipo no gatilho; sem arquivos definidos.

📌 **Asset Spec** — depois da art bible aprovada, rode `/asset-spec system:criatura`.

## Game Feel

- **Montagem rápida e sem punição:** escolher e encaixar é imediato, sem minigame; o encaixe tem resposta visual no mesmo frame (a peça "trava" no lugar e a criatura se redesenha).
- **A luta é para assistir:** a leitura é clara, com gatilhos e eficácia visíveis; o jogador entende por que ganhou ou perdeu sem ler números.
- **Entrada:** toque e mouse igualmente principais nas estações; W/S, A/D, Enter e Esc funcionam como atalhos.

## UI Requirements

- **Telas de montagem (Junção e Ressurreição, `estacoes.md`):** na Junção, os 5 encaixes de partes; na Ressurreição, a runa; no Armamento (depois da liberação), o equipamento; cada tela com a lista de peças em estoque; pré-visualização da criatura; soma de Vida, Força e Resistência; tipo e habilidade da runa; passivas das partes.
- **Contra a onda:** mostra a próxima onda e, a eficácia (definida em `inimigos.md`) do tipo escolhido contra ela (eficaz, normal, fraco).
- **Estados escritos:** motivo de todo botão desabilitado ("falta runa") e aviso quando a peça some do estoque.
- **Base:** 640×360, texto de pelo menos 8 px lógicos.

📌 **UX Flag — Criatura**: este sistema tem requisitos de UI. Na pré-produção, rode `/ux-design` para a tela de montagem antes de escrever épicos.

## Cross-References

| Documento | O que é referenciado |
|---|---|
| `design/gdd/terminal.md` | O Shopping vende as peças; o Relatório mostra status e runa das criaturas |
| `ficha-incremento-v1.1.md` (seções 2.1, 2.3, 2.4, 2.5) | Catálogo atual, estações de fabricação, arena automática e retorno |
| `design/game-brief.md` (Out of scope) | O pedido de partes variadas e de monster building com inimigos que têm força, resistência e vulnerabilidade |

## Acceptance Criteria

> `qa-lead` não consultado: modo solo. Revisar manualmente antes da produção.
> Sem seção de Formulas (tier minimal): a fórmula de dano recebido, máx(1, dano do inimigo − Resistência), está inline na regra 6 e nos critérios 8 e 9.

**Montagem**
1. **GIVEN** estoque com um torso e uma runa, **WHEN** o jogador monta na Junção e reanima na Ressurreição, **THEN** a criatura existe, torso e runa saem do estoque e a verba não muda.
2. **GIVEN** estoque sem runa e um corpo montado, **WHEN** o jogador tenta reanimar na Ressurreição, **THEN** é recusado, o estoque não muda e a tela escreve "falta runa". O mesmo vale para "falta torso" na Junção e "falta corpo" na Ressurreição.
3. **GIVEN** um encaixe com uma peça escolhida, **WHEN** o jogador escolhe outra peça do mesmo encaixe, **THEN** a nova substitui a anterior e só uma peça fica no encaixe.
4. **GIVEN** a bancada aberta e a peça escolhida em estoque 1, **WHEN** a peça some do estoque, **THEN** o encaixe volta para "nenhuma" (ou a próxima disponível, nos obrigatórios) e a tela avisa.
5. **GIVEN** a bancada aberta durante a montagem, **WHEN** o jogador aperta Esc, **THEN** nada é consumido e nenhuma criatura é criada.
6. **GIVEN** uma criatura já montada, **WHEN** o jogador tenta montar outra, **THEN** é recusado ("já há uma criatura na bancada").

**Status e passivas**
7. **GIVEN** Corpo Reforçado, Garras de Harpia, Elmo de Osso e uma Lâmina Enferrujada equipada, sem melhorias e com minigame "normal", **WHEN** a criatura é montada, **THEN** o status final é Vida 110, Força 16 e Resistência 2, e as passivas listadas.
7a. **GIVEN** o N1 da Junção, minigame "ótimo" (+10%) e Corpo Reforçado + Garras de Harpia, **WHEN** o corpo é montado, **THEN** Vida = `round(100 × 1,10 × 1,10) = 121` e Força = `round(13 × 1,10) = 14`, e a Resistência continua 1.
8. **GIVEN** Resistência 3 e um inimigo de dano 13, **WHEN** o inimigo ataca, **THEN** a criatura perde 10 de vida.
9. **GIVEN** Resistência 5 e um inimigo de dano 2, **WHEN** o inimigo ataca, **THEN** a criatura perde 1 de vida (nunca 0).
10. **GIVEN** modificadores que levariam Força ou Vida a 0 ou menos, **WHEN** a criatura é montada, **THEN** os dois valem pelo menos 1.

**Runa, tipo e gatilhos**
11. **GIVEN** uma runa de Fogo, **WHEN** a criatura ataca um inimigo, **THEN** o dano é do tipo Fogo e o resultado mostra se foi eficaz, normal ou fraco (conforme o GDD de Inimigos).
12. **GIVEN** uma runa com gatilho no início da luta (Fogo), **WHEN** a luta começa, **THEN** a habilidade dispara no turno 1, antes do golpe normal, sem ação do jogador.
13. **GIVEN** uma runa com gatilho periódico (a cada N turnos), **WHEN** passam N turnos de 0,6 s, **THEN** a habilidade dispara a cada N turnos.
14. **GIVEN** uma runa com gatilho por vida baixa, **WHEN** a vida cruza o limiar, **THEN** dispara uma única vez na luta; se o golpe que cruza o limiar mata a criatura, não dispara.
15. **GIVEN** dois gatilhos no mesmo turno, **WHEN** o turno resolve, **THEN** a ordem é início da luta, periódico, vida baixa.
16. **GIVEN** a Runa Instável e a mesma semente e as mesmas escolhas, **WHEN** a luta roda duas vezes, **THEN** os danos de cada golpe são idênticos e ficam entre ×0,4 e ×1,8 do dano base.

**Ciclo de vida**
17. **GIVEN** uma criatura montada, **WHEN** a luta termina (vitória ou derrota), **THEN** a criatura é perdida e a bancada fica livre.
18. **GIVEN** uma criatura montada e rodadas por fazer, **WHEN** o jogador sai da bancada sem soltá-la, **THEN** ela continua montada e a verba não é considerada inconclusiva.
19. **GIVEN** uma criatura montada, **WHEN** o dia fecha por encerramento incompleto, **THEN** ela é recolhida sem retorno.

**Design (sem receita dominante)**
20. **GIVEN** o catálogo de MVP, **WHEN** um QA compara as peças de um mesmo encaixe, **THEN** nenhuma tem status maior, custo menor e passiva melhor que outra ao mesmo tempo.

## Open Questions

| # | Pergunta | Dono | Resolver até |
|---|---|---|---|
| 1 | Lista final de tipos (Físico, Fogo, Gelo, Sombra são provisórios) | Diretor do jogo | Antes do GDD de Inimigos |
| 2 | ~~Quantas peças por encaixe~~ Resolvida: 2 por encaixe no MVP (tabela da regra 9). Falta só a origem lore das criaturas místicas | Diretor do jogo + narrativa | Parcial |
| 3 | ~~Valores de N e do limiar~~ Resolvida: Gelo N=3, Sombra 30% e cura 25, Fogo 8 (tabela da regra 8, provisórios) | Diretor do jogo | Resolvida |
| 4 | Catálogo e custos provisórios (tabela da regra 9): como se encaixam no budget de 100 | Diretor do jogo | Na implementação, com `/balance-check` |
| 5 | ~~Os inimigos têm tipo de ataque?~~ Resolvida em `inimigos.md`: sim, 1 tipo por inimigo | Diretor do jogo | Resolvida |
| 6 | De onde vêm as partes na lore (a Coleta)? | Diretor do jogo + narrativa | Quando o colega da Coleta for projetado |
| 7 | Habilidade com ação do jogador (action clicks) no futuro | Diretor do jogo | Quando as interações na arena forem projetadas |
