# Inimigos

> **Status**: Designed (pendente de review)
> **Author**: usuário + Claude (modo solo)
> **Last Updated**: 2026-12-03
> **Last Verified**: 2026-12-03
> **CD-GDD-ALIGN**: não executado (modo solo)
> **Implements Pillar**: sem pilares definidos (tier minimal); serve o monster building do `design/game-brief.md`

## Summary

Os inimigos são os adversários em ondas de três que a Empresa solta contra cada criatura. Cada um tem Vida, Força, Resistência, um tipo de ataque e fraqueza e resistência a tipos de dano, de modo que o jogador lê a onda e monta a criatura com as peças e a runa certas. Sem eles, a receita segura venceria sempre e a montagem não teria decisão.

> **Quick reference** — Layer: `Foundation` · Priority: `MVP` · Key deps: `Criatura, Arena e rodadas, Expediente` *(Layer e Priority inferidos do brief, sem systems index)*

## Overview

Os inimigos são os adversários que a Empresa solta na arena contra cada criatura, em ondas de três por rodada. Cada inimigo tem **Vida, Força** (o dano que causa), **Resistência** (reduz o dano que recebe) e **Vulnerabilidade** (os tipos de dano que o ferem mais ou menos, em escala eficaz/normal/fraco). O jogador não os controla: lê o dossiê da onda no terminal e na bancada e monta a criatura com as peças e a runa que melhor respondem a ela. É a outra metade do monster building: sem inimigos variados, a receita segura venceria todos os dias e a montagem seria só uma conta de custo. O jogador sente que **leu o adversário e montou a resposta**, ou que errou por escolha própria, nunca por azar opaco.

## Detailed Design

> `game-designer`, `systems-designer` e `ai-programmer` não consultados: modo solo. Revisar manualmente antes da produção.

### Core Rules

1. **Atributos.** Todo inimigo tem Vida, Força (dano por golpe), Resistência (valor fixo que reduz o dano recebido), **tipo de ataque** (Físico, Fogo, Gelo ou Sombra, *provisório*, a mesma lista da Criatura), **vulnerabilidade** por tipo e **valor de abate** (moedas). Tudo vem de uma tabela de dados.
2. **Vulnerabilidade, três níveis fixos.** Para cada tipo da criatura, o inimigo é **fraco** (dano ×1,5), **normal** (×1,0) ou **resistente** (×0,5). Cada inimigo tem exatamente 1 tipo fraco e 1 resistente (diferentes); os outros são normais. Nunca é fraco ou resistente a todos.
3. **Dano da criatura ao inimigo** = máx(1, arredondar(Força efetiva × multiplicador de eficácia) − Resistência do inimigo). "Força efetiva" já inclui a variação da runa (Criatura, regra 8).
4. **Dano do inimigo à criatura** = Força do inimigo, no tipo do ataque; a criatura aplica a regra 6 do seu GDD (máx(1, dano − Resistência), mais passivas por tipo).
5. **Ordem do turno** (0,6 s, como no protótipo): a criatura golpeia o primeiro inimigo vivo da onda; se ele sobreviver, só ele contra-ataca. Os inimigos caem em sequência.
6. **Catálogo do MVP** *(provisório: valores partem do protótipo e vão para `config.js`)*:

| Inimigo | Vida | Força | Resist. | Ataque | Fraco a | Resiste a | Drop (1 por abate) |
|---|---|---|---|---|---|---|---|
| Caçador | 30 | 13 | 0 | Físico | Fogo | Gelo | Couro Rachado |
| Arqueiro | 20 | 18 | 0 | Físico | Gelo | Sombra | Couro Rachado |
| Brutamontes | 50 | 9 | 2 | Físico | Sombra | Físico | Ferro Bruto |
| Piromante | 24 | 12 | 0 | Fogo | Gelo | Fogo | Brasa |
| Criomante | 26 | 11 | 1 | Gelo | Fogo | Gelo | Geada |
| Exorcista | 28 | 14 | 1 | Sombra | Físico | Sombra | Pó Sagrado |

7. **Valor de abate** de cada inimigo parte de 15 moedas (o `killReward` do protótipo); a fórmula do retorno continua da Criatura e da Arena.
8. **Ondas por tabela de dados:** a tabela diz, por dia e rodada, quais 3 inimigos entram (ordem fixa). O Dia 1 usa só os três Físicos (ensina o básico); inimigos elementais entram a partir do Dia 2; todo dia tem pelo menos uma onda em que um tipo não Físico seja eficaz (×1,5) contra pelo menos 2 dos 3 inimigos, para a runa Básica não ser sempre a melhor. O conteúdo da tabela vai para dados, não para este GDD.
9. **Dossiê sempre visível:** a onda da rodada mostra, por inimigo, nome, Vida, Força, Resistência, tipo de ataque, fraqueza e resistência. Não há informação oculta de inimigos (o índice de eficiência continua oculto, é outro sistema).
10. **Sem inimigo dominante:** nenhuma onda pode ser vencida por uma só build em todos os dias; se a receita segura (Físico) vencer tudo, é defeito de design (kill condition do brief).

### States and Transitions

| Estado | Vai para | Quando |
|---|---|---|
| Na onda (vivo) | Em duelo | Passa a ser o primeiro vivo da onda |
| Em duelo | Derrotado | Vida chega a 0 |
| Derrotado | Removido | Mostra o abate e paga o valor de abate |
| Na onda ou em duelo | Descartado | A criatura morre; os restantes não rendem |

### Interactions with Other Systems

| Sistema | O que flui | Dono da interface |
|---|---|---|
| Criatura | Recebe o tipo e a Força efetiva; devolve dano por tipo e eficácia | Inimigos define os multiplicadores; Criatura define os tipos |
| Arena | Recebe a onda (3 inimigos) e resolve os turnos | Arena |
| Expediente | Informa dia e rodada para escolher a onda na tabela | Expediente |
| Terminal (Relatório) | Lê o dossiê da onda atual | Terminal |
| Estações (`estacoes.md`) | A Ressurreição mostra a eficácia do tipo da runa contra a onda; a Forja usa os drops de matéria-prima dos inimigos (*provisório, a tabela de drops está nas Open Questions*) | Estações |

## Edge Cases

> `systems-designer` não consultado: modo solo. Revisar manualmente antes da produção.

- **Se Força efetiva × multiplicador, menos a Resistência do inimigo, for ≤ 0:** o dano é 1 (nunca zero); a luta sempre termina.
- **Se a runa Instável der golpe fraco (×0,4) contra inimigo resistente (×0,5):** vale o mínimo de 1 depois do arredondamento.
- **Se a onda tiver menos de 3 inimigos (erro de tabela):** roda com os que existem; se não tiver nenhum, a rodada usa a onda padrão do Dia 1 e o erro vai para a consola. A luta não trava.
- **Se um inimigo da tabela não existir no catálogo:** é substituído por um Caçador e o erro é registado.
- **Se a tabela não tiver linha para o dia ou rodada atual:** vale a última linha do dia anterior (a do Dia 1, se não houver nenhuma).
- **Se a criatura matar o último inimigo no turno em que ele a atingiria:** não há contra-ataque; a criatura golpeia primeiro.
- **Se a criatura cair com inimigos vivos:** só os abates já feitos rendem; os restantes são descartados.
- **Se um inimigo tiver o mesmo tipo como fraco e resistente (erro de dados):** vale normal (×1,0) e o erro é registado.
- **Se um inimigo do catálogo não tiver tipo fraco ou resistente:** vale o dado, mas o teste de dados falha e ele fica fora do MVP.
- **Se a Resistência de um inimigo anular quase todo o dano possível da criatura:** é defeito de balanço, não regra; o mínimo de 1 evita bloqueio e `/balance-check` deve sinalizar.
- **Se o jogador abrir o dossiê quando a onda ainda não está definida:** mostra "onda não anunciada" em vez de dados inventados.
- **Se um valor de abate for 0:** é válido (inimigo sem retorno); a vitória ainda paga o bônus.
- **Se o dossiê não couber na tela:** os campos nunca são cortados; o texto quebra em linhas.
- **Se duas ondas seguidas forem iguais:** é permitido; a tabela de dados decide.

## Dependencies

| Sistema | Direção | Natureza | Interface |
|---|---|---|---|
| Criatura (`criatura.md`) | Esta depende dela | Hard | Lista de tipos e Força efetiva; o dano recebido pela criatura segue a regra 6 do GDD dela |
| Expediente *(sem GDD)* | Esta depende dele | Hard | Dia e rodada escolhem a linha da tabela de ondas |
| Arena e rodadas *(sem GDD)* | Dependente | Hard | Recebe a onda e resolve os turnos |
| Terminal (`terminal.md`) | Dependente | Soft | O Relatório mostra o dossiê; sem ele mostra só o nome da onda |
| Estações (`estacoes.md`) | Dependente | Soft | A Ressurreição mostra a eficácia da runa contra a onda; a Forja recebe drops de matéria-prima |

**Bidirecionalidade:** `criatura.md` e `terminal.md` já listam os Inimigos nas suas tabelas. Arena e Expediente devem listá-los quando tiverem GDD (tier minimal: hoje nenhum tem). A lista de tipos é definida na Criatura e a tabela de eficácia aqui: se os tipos mudarem, os dois GDDs mudam juntos.

## Visual/Audio Requirements

> `art-director` não consultado: modo solo. Revisar manualmente antes da produção. **NOT SOURCEABLE: não há art bible ainda**; revisar depois de `/art-bible`.

- Cada inimigo tem silhueta própria e legível a 640×360 (caçadores humanos; conjuradores com aura na cor do tipo de ataque).
- Feedback do golpe: número de dano com marca de eficácia (seta para cima = fraco, escudo = resistente), na cor do tipo.
- O abate mostra o valor de abate a subir.
- **Áudio:** sem som no protótipo; intenção do MVP: um som distinto para golpe eficaz e para golpe resistido.

📌 **Asset Spec** — depois da art bible aprovada, rode `/asset-spec system:inimigos`.

## Game Feel

- A eficácia lê-se num relance, sem números: o golpe fraco "estala" (pausa curta e tremor), o resistido "bate no escudo".
- A luta é para assistir: o jogador entende a vitória ou a derrota pela eficácia que viu, não por uma conta.

## UI Requirements

- **Dossiê da onda** (Relatório e bancada): 3 cartões com nome, Vida, Força, Resistência, ícone do tipo de ataque e marcas de fraqueza e resistência.
- Na bancada, o tipo da runa escolhida mostra eficaz, normal ou fraco contra cada inimigo.
- Texto de pelo menos 8 px lógicos; a cor nunca é o único sinal (ícone e texto também).

📌 **UX Flag — Inimigos**: na pré-produção, rode `/ux-design` para o dossiê antes de escrever épicos.

## Cross-References

| Documento | O que é referenciado |
|---|---|
| `design/gdd/criatura.md` | Tipos, Força efetiva, regra 6 do dano recebido, runa Instável |
| `design/gdd/terminal.md` | Dossiê no Relatório |
| `ficha-incremento-v1.1.md` (seção 2.4) | Caçador, Arqueiro, Brutamontes, turno de 0,6 s, retorno por abates |
| `design/game-brief.md` | Pedido de inimigos com força, resistência e vulnerabilidade; kill condition |

## Acceptance Criteria

> `qa-lead` não consultado: modo solo. Revisar manualmente antes da produção. Sem secção Formulas (tier minimal): os valores estão nas Core Rules.

1. **GIVEN** o catálogo carregado, **WHEN** se lê cada inimigo, **THEN** todos têm Vida, Força, Resistência, tipo de ataque, valor de abate e exatamente 1 tipo fraco e 1 resistente, diferentes entre si.
2. **GIVEN** uma criatura de Força efetiva 20 e runa de Fogo contra um Caçador (Vida 30, Resistência 0, fraco a Fogo), **WHEN** ela golpeia, **THEN** o dano é 30 (20 × 1,5 − 0) e o Caçador cai em 1 golpe.
3. **GIVEN** uma criatura de Força 20 e runa Física contra um Brutamontes (Resistência 2, resiste a Físico), **WHEN** ela golpeia, **THEN** o dano é 8 (20 × 0,5 − 2).
4. **GIVEN** um inimigo normal ao tipo da criatura, **WHEN** ela golpeia, **THEN** o multiplicador é ×1,0 e o dano é Força − Resistência.
5. **GIVEN** Força × multiplicador menor ou igual à Resistência do inimigo, **WHEN** a criatura golpeia, **THEN** o dano é 1, nunca 0.
6. **GIVEN** um Arqueiro (Força 18, ataque Físico) e uma criatura com Resistência 5 sem passivas, **WHEN** ele a golpeia, **THEN** a criatura perde 13 de Vida.
7. **GIVEN** um Piromante (ataque Fogo) e uma criatura com passiva "+1 de resistência contra Fogo", **WHEN** ele a golpeia, **THEN** a Resistência usada é a base mais 1.
8. **GIVEN** uma onda de 3 inimigos, **WHEN** a luta começa, **THEN** a criatura golpeia sempre o primeiro inimigo vivo e só ele contra-ataca, a cada 0,6 s.
9. **GIVEN** o último inimigo com Vida menor ou igual ao dano da criatura, **WHEN** ela golpeia, **THEN** ele cai e não há contra-ataque.
10. **GIVEN** a criatura morre com 1 abate feito, **WHEN** a luta termina, **THEN** só esse abate rende o valor de abate.
11. **GIVEN** a tabela de ondas com o Dia 1 definido, **WHEN** se carrega cada rodada do Dia 1, **THEN** todas as ondas têm 3 inimigos de ataque Físico.
12. **GIVEN** a tabela de ondas, **WHEN** se calcula, para cada tipo não Físico, o multiplicador contra cada onda de um dia, **THEN** pelo menos uma onda por dia tem um tipo não Físico eficaz (×1,5) contra pelo menos 2 dos 3 inimigos *(teste de dados)*.
13. **GIVEN** a onda atual, **WHEN** o jogador abre o dossiê no terminal ou na bancada, **THEN** cada inimigo mostra nome, Vida, Força, Resistência, tipo de ataque, fraqueza e resistência.
14. **GIVEN** uma tabela de ondas sem linha para o dia atual, **WHEN** a rodada começa, **THEN** vale a última linha do dia anterior e o jogo não trava.
15. **GIVEN** um inimigo da tabela que não existe no catálogo, **WHEN** a onda é montada, **THEN** entra um Caçador no lugar e o erro aparece na consola.
16. **GIVEN** a mesma semente e as mesmas escolhas, **WHEN** a luta se repete, **THEN** o resultado é idêntico (inclui a runa Instável).
17. **GIVEN** a receita segura (Corpo Reforçado + Runa Instável + Lâmina, todos Físicos), **WHEN** se simulam os 5 dias, **THEN** a receita não vence todas as rodadas *(teste de balanço, kill condition do brief)*.
18. **GIVEN** `config.js`, **WHEN** se muda o multiplicador fraco de 1,5 para 2,0, **THEN** o dano da regra 2 muda sem alterar o código.

## Open Questions

| # | Pergunta | Dono | Resolver até |
|---|---|---|---|
| 1 | Lista final de tipos (provisórios, partilhada com a Criatura) | Diretor do jogo | Antes de implementar |
| 2 | Valores finais do catálogo e dos multiplicadores (×1,5 / ×0,5) | Diretor do jogo | Na implementação, com `/balance-check` |
| 3 | Conteúdo da tabela de ondas por dia e rodada, e o ritmo de entrada dos elementais | Diretor do jogo | Antes de balancear |
| 4 | Chefes ou inimigos especiais por dia | Diretor do jogo | Quando os Dias 6+ forem projetados |
| 5 | Valor de abate diferente por inimigo | Diretor do jogo | Na implementação |
| 6 | O dossiê aparece também no Shopping? (herdada do terminal) | Diretor do jogo | No ux-design |
| 7 | Lore dos inimigos (os caçadores de monstros, LOR-05) | Diretor do jogo + narrativa | Quando a lore for integrada |
| 8 | Inimigos com habilidades ou ação própria além do golpe | Diretor do jogo | Quando as interações na arena forem projetadas |
| 9 | ~~Drops de matéria-prima por inimigo~~ Resolvida em `forja.md`: fixo por tipo de inimigo, 1 por abate (coluna Drop) | Diretor do jogo | Resolvida |
