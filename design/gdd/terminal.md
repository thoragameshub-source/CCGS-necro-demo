# Terminal

> **Status**: Designed (pendente de review)
> **Author**: usuário + Claude
> **Last Updated**: 2026-12-03
> **CD-GDD-ALIGN**: não executado (modo solo)
> **Last Verified**: 2026-12-03
> **Implements Pillar**: (sem pillars definidos; vem do brief: economia aberta + índice oculto + sátira educada)

## Summary

O terminal é o computador de expediente do pátio: um desktop com cinco apps (Shopping, Relatório, E-mails, Manutenção de Bancadas e Planta) onde o jogador compra insumos, melhora as estações e reposiciona o pátio, confere diretrizes e estatísticas e lê as mensagens da Empresa e do colega da Coleta. Dá à economia aberta e à sátira educada um ponto de contato dentro do mundo e é o canal por onde a lore chega ao jogo. Também concentra o fechamento do dia: bater ponto e as saídas da verba inconclusiva.

> **Quick reference** — Layer: `Foundation` · Priority: `MVP` · Key deps: `Expediente, Estoque e catálogo, Arena e rodadas, Índice/RH, Inimigos (`inimigos.md`), Lore/colega da Coleta (a projetar)` *(Layer e Priority inferidos do brief, sem systems index)*

## Overview

O terminal é o computador de expediente do pátio: um desktop com cinco apps. **Shopping** compra os insumos da montagem e da Forja. **Manutenção de Bancadas** gasta os pontos de melhoria das estações e **Planta** reposiciona as estações no pátio (ambos definidos em `estacoes.md`). **Relatório** mostra diretrizes, metas e estatísticas das rodadas. **E-mails** traz mensagens da Empresa e do colega da Coleta. É por ele que a Empresa se comunica com o funcionário, que o jogador se prepara e planeja o dia antes de ir à bancada, e que a lore é entregue ao jogo.

Não é o único canal. A **HUD** continua sendo o ponto de exibição de verba, placar, metas e dados de rodada durante o dia. Interações fora do terminal (no pátio, a definir) podem variar o ritmo e dar profundidade à narrativa.

**Fantasia do jogador:** sentar diante do sistema da Empresa e perceber, relatório a relatório e e-mail a e-mail, o quanto ela é educada ao espremer você.

**Hoje (protótipo):** o terminal só bate ponto, pede empréstimo e encerra incompleto. A compra fica no depósito e o balanço é uma tela à parte. Este GDD descreve o alvo do MVP.

## Detailed Design

> `game-designer`, `ux-designer`, `ui-programmer`, `art-director` e `technical-artist` não consultados: modo solo. Revisar manualmente antes da produção.

### Core Rules

1. **Abrir e fechar.** Clicar na estação Terminal leva o goblin até ela e abre o desktop. Esc fecha. Fica disponível a qualquer hora do dia **fora da luta e sem tela de estação aberta** (a Arena e as estações consomem a entrada enquanto ativas) e não consome tempo. O dia só fecha pelo "Bater ponto" ou pelas saídas da verba inconclusiva.
2. **Desktop (home).** Cinco ícones (Shopping, Relatório, E-mails, Manutenção de Bancadas e Planta; o de E-mails mostra um marcador de mensagem nova) e o **painel de expediente**: luz de verba inconclusiva, "Bater ponto", "Pedir empréstimo (50)" e "Encerrar expediente incompleto". Disponibilidade, confirmação e saídas por dia seguem o protótipo atual: bater ponto só depois da última rodada e com confirmação; empréstimo e encerramento só com a verba inconclusiva e conforme o dia (Dia 1: empréstimo ilimitado; Dias 2 e 3: 1 pedido; Dias 4 e 5: nenhum; encerramento incompleto nos Dias 2 a 5; do Dia 6 em diante, demissão recomendada).
3. **Um app por vez.** Clicar no ícone abre o app em tela cheia. "Voltar" ou Esc volta ao desktop.
4. **Shopping.** Catálogo das peças, runas e (depois do Armamento) equipamentos da Criatura, mais, depois da liberação, a aba **Ingredientes** (Pó de Osso e Bile Cinzenta, da Alquimia, a partir do Dia 3) e a aba **Materiais** (Aço Bruto, 15, da Forja, a partir do Dia 4), com custo e efeito, e o estoque atual. Os drops dos inimigos não são vendidos. O catálogo cresce com as estações liberadas (`estacoes.md`). A **compra é direta**: soma o item ao estoque e desconta da verba. É recusada sem verba, depois da última rodada ou com o dia encerrando. Os valores vêm da fonte única do protótipo (`config.js`).
5. **Depósito.** Deixa de vender. Vira a vista do estoque (somente leitura); as estações (Junção, Ressurreição e as demais) continuam usando o estoque.
6. **Relatório.** Mostra (a) as **diretrizes do dia**: cobrir o budget (resultado ≥ 0), cota de produção (n de 5) e meta de resultado (≥ +30), com o resultado parcial (caixa − budget − empréstimo); (b) as **estatísticas das rodadas do dia**, uma linha por rodada: onda enfrentada, vitória ou derrota, abates e retorno, mais o total; (c) o resumo dos dias anteriores (resultado e se houve advertência). **Nunca mostra o índice de eficiência** (só na chave de desenvolvimento).
7. **E-mails.** Caixa de entrada com remetente, assunto e lido/não lido. Remetentes: a **Empresa** (abertura do dia, comunicados do RH) e o **colega da Coleta**. O jogador lê e pode **responder escolhendo entre 2 e 3 respostas prontas**. A resposta **não altera verba, estoque, índice, diretrizes nem a arena**: só fica registrada e pode mudar o tom das mensagens seguintes do colega.
8. **Entrega de e-mails.** No início do dia (abertura da Empresa), ao mudar a faixa de eficiência (comunicado do RH, que hoje só aparece como recado) e como parte do balanço. O colega manda **no máximo 1 mensagem por dia** *(valor provisório, a testar)*.
9. **HUD.** Continua sendo o ponto de exibição de verba, placar do dia, metas e recado da Empresa durante o dia. O terminal não escreve na HUD.
10. **O jogador não pode:** ver os pontos do índice; comprar fora do Shopping; bater ponto antes da cota; usar o e-mail para mudar a economia.

### States and Transitions

| Estado | Vai para | Quando |
|---|---|---|
| Fechado (jogo no pátio) | Desktop | Clique no Terminal (o goblin chega) ou E/Enter perto dele |
| Desktop | Shopping, Relatório, E-mails, Manutenção de Bancadas ou Planta | Clique no ícone |
| App aberto | Desktop | Voltar ou Esc |
| Desktop | Fechado | Esc |
| Desktop | Confirmando | "Bater ponto" ou "Encerrar incompleto" habilitados |
| Confirmando | Balanço | Enter de novo; Esc volta ao Desktop |
| Balanço | Próximo dia, Resultados ou Recomeço do dia | Enter (Recomeço na demissão recomendada) |

### Interactions with Other Systems

| Sistema | O que flui | Dono da interface |
|---|---|---|
| HUD | Lê verba, placar e recado; o terminal não escreve nele | HUD |
| Expediente (budget, cota, empréstimo, saídas por dia) | O terminal chama as ações; o expediente valida | Expediente |
| Estoque / estações / depósito | O Shopping grava no estoque; as estações e o depósito leem | Estoque |
| Estações (`estacoes.md`) | Os apps Manutenção de Bancadas e Planta leem e alteram níveis, pontos e posições | Estações |
| Arena / rodadas | A arena grava o registro de cada rodada; o Relatório lê | Arena |
| Índice / RH | O RH emite comunicados que viram e-mails; o terminal nunca lê os pontos | Índice / RH |
| Inimigos (`inimigos.md`) | O Relatório e a vista de onda mostram o dossiê dos inimigos (Vida, Força, Resistência, tipo de ataque, fraqueza e resistência) | Inimigos |
| Lore / colega da Coleta *(a projetar, provisório)* | Texto e cadência dos e-mails do colega | Narrativa |

## Edge Cases

> `systems-designer` não consultado: modo solo. Revisar manualmente antes da produção.

- **Se a verba for exatamente igual ao custo do item no Shopping:** a compra é aceita; só é recusada com verba menor que o custo (igual ao protótipo).
- **Se o jogador comprar com uma criatura já na bancada ou em montagem:** a compra é aceita; o estoque é independente da bancada.
- **Se o Shopping for aberto depois da última rodada ou com o dia encerrando:** os itens aparecem, mas o botão de compra fica desabilitado, com o motivo escrito ("a última rodada já passou").
- **Se a verba ficar inconclusiva com o desktop aberto:** a luz do painel acende na hora e as saídas (empréstimo, encerramento) são habilitadas conforme o dia.
- **Se for o Dia 6 em diante e a verba ficar inconclusiva com o terminal aberto:** o terminal fecha sozinho, o dia fecha em 1,5 s e o balanço mostra "Demissão recomendada" (comportamento do protótipo, sem exceção para o terminal aberto).
- **Se o jogador pedir empréstimo e a verba voltar a bastar:** o painel recalcula; "Encerrar incompleto" e novos empréstimos voltam a ficar desabilitados.
- **Se o jogador pressionar Esc na tela de confirmação:** volta ao desktop sem fechar o dia e sem mudar nada.
- **Se o jogador clicar numa estação do pátio com o desktop aberto:** o clique é ignorado; o terminal consome toda a entrada até fechar.
- **Se o jogador bater ponto com e-mails não lidos:** o dia fecha normalmente. Os e-mails continuam não lidos e passam ao dia seguinte.
- **Se um e-mail da Empresa e um do colega da Coleta chegarem no mesmo momento:** os dois entram, a Empresa primeiro; a caixa ordena do mais recente para o mais antigo.
- **Se o colega da Coleta não tiver mais mensagens no roteiro:** ele fica em silêncio; nunca repete mensagem já enviada.
- **Se o jogador não responder a um e-mail:** nada trava; o roteiro segue sem a resposta, com o tom neutro.
- **Se uma faixa de eficiência mudar durante o dia:** o comunicado do RH entra como e-mail **e** aparece como recado curto na HUD. O e-mail é o registro; o recado é o aviso. Nenhum dos dois mostra pontos.
- **Se o dia for refeito (demissão recomendada):** a caixa de e-mails volta ao estado do começo do dia (mensagens recebidas, lidas e respostas do dia perdido somem), junto com o índice e os históricos. A Empresa "finge que o dia não aconteceu", inclusive no e-mail.
- **Se a chave de desenvolvimento do índice estiver ligada:** só o Relatório e a HUD mostram os pontos; nada mais no terminal muda.

## Dependencies

**O terminal depende de (upstream)**

| Sistema | Tipo | Interface |
|---|---|---|
| Expediente (budget, cota, empréstimo, saídas por dia, fechamento) | Hard | O terminal chama bater ponto, empréstimo e encerramento incompleto; o Expediente valida e executa |
| Estoque e catálogo de itens | Hard | O Shopping grava no estoque e lê custos e efeitos |
| Arena e rodadas | Hard | O Relatório lê o registro de cada rodada (onda, resultado, abates, retorno) |
| Criatura (`design/gdd/criatura.md`) | Soft | O Relatório lê status e runa da criatura de cada rodada; o Shopping vende as partes, runas e equipamentos dela |
| Estações (`design/gdd/estacoes.md`) | Hard | Os apps Manutenção de Bancadas e Planta leem e alteram níveis, pontos e posições; o catálogo do Shopping cresce com as liberações |
| Armamento (`design/gdd/armamento.md`) | Soft | O Shopping vende Lâmina Enferrujada e Placa de Ferro a partir do Dia 2 |
| Alquimia (`design/gdd/alquimia.md`) | Soft | O Shopping vende os ingredientes (aba Ingredientes, a partir do Dia 3) |
| Forja (`design/gdd/forja.md`) | Soft | O Shopping vende o Aço Bruto (aba Materiais, a partir do Dia 4) |
| Índice de eficiência e RH | Soft | O RH emite comunicados que viram e-mails; o terminal nunca lê pontos |
| Inimigos (`inimigos.md`: força, resistência, vulnerabilidade) | Soft | Dossiê no Relatório; sem ele, o Relatório mostra só o nome da onda |
| Lore e colega da Coleta *(a projetar)* | Soft, provisório | Conteúdo e cadência dos e-mails do colega; sem ele, só chegam e-mails da Empresa |

**Dependem do terminal (downstream)**

| Sistema | Tipo | O que espera |
|---|---|---|
| Narrativa / lore | Hard | O terminal é o canal de e-mails por onde a lore chega ao jogo |
| Depósito | Soft | Passa a ser a vista do estoque; a compra sai dele |
| Fim do dia e balanço | Soft | "Bater ponto" nasce no terminal |

**Bidirecionalidade:** `arena.md`, `inimigos.md`, `criatura.md`, `estacoes.md`, `armamento.md`, `alquimia.md` e `forja.md` já citam o terminal. Quando o Expediente, o Estoque, o Índice/RH e a Narrativa tiverem GDD, cada um deve listá-lo conforme as tabelas acima (tier minimal: hoje não têm).

## Visual/Audio Requirements

> `art-director` não consultado: modo solo. Revisar manualmente antes da produção. **NOT SOURCEABLE: não há art bible ainda**; revisar depois de `/art-bible`.

- **Olhar:** o desktop é a "tela de cristal rúnico" do terminal (LOR-09), em pixel art no mesmo 640×360 e na mesma grade do pátio. Fundo escuro de ferro com brilho ciano, tipografia monoespaçada, a marca da Empresa (diamante sem letras) como papel de parede.
- **Ícones:** Shopping (caixote carimbado), Relatório (prancheta), E-mails (envelope com o selo da Empresa), Manutenção de Bancadas (engrenagem com chave inglesa) e Planta (planta baixa em grade). Cada um com silhueta própria. Marcador de novidade: ponto vermelho pulsante no ícone de E-mails.
- **Feedback visual:** compra aceita: o item pisca e entra no estoque; compra recusada: o botão treme e o motivo aparece em texto; a luz de verba inconclusiva pulsa no painel; botão desabilitado fica apagado com o motivo escrito.
- **Áudio:** sem som no protótipo. Intenção para o MVP: clique de teclado, aviso de e-mail novo e tom grave na recusa; sem arquivos definidos.

📌 **Asset Spec** — depois da art bible aprovada, rode `/asset-spec system:terminal` para as descrições por asset.

## Game Feel

- **Meta de sensação:** o terminal nunca é a parte lenta do dia. A lentidão burocrática mora no texto da Empresa, não nos cliques.
- **Resposta:** todo clique tem resposta visual no mesmo frame; a troca de app é instantânea, sem animação de janela; comprar não pede diálogo de confirmação; com mouse e teclado é direto, e em toque o primeiro toque vira "Confirmar?" por 2 s (só bater ponto e encerrar incompleto têm diálogo em qualquer entrada).
- **Entrada:** toque e mouse igualmente principais; W/S e setas, Enter ou E e Esc funcionam como atalhos em todas as telas, como já no protótipo.

## UI Requirements

- **Telas:** Desktop (ícones e painel de expediente), Shopping, Relatório, E-mails (lista, leitura e respostas), Confirmação de ponto e Balanço (já existe).
- **Base:** 640×360 lógicos, texto de decisão (preços, motivos, e-mails, botões) em 12 px lógicos e rótulos curtos em 8 px (`design/ux/interaction-patterns.md`, P3); alvos de toque de pelo menos 40×40.
- **Estado visível:** a verba, a rodada atual e a luz de verba inconclusiva aparecem em todo app; controles na tela; motivo de todo botão desabilitado escrito.
- **Acessibilidade:** requisitos do projeto ainda não definidos (`design/accessibility-requirements.md` não existe).

**Spec de UX:** `design/ux/terminal.md` (Desktop, Shopping, Relatório, E-mails, Manutenção, Planta e Confirmação).

## Cross-References

| Documento | O que é referenciado |
|---|---|
| `design/gdd/criatura.md` | Partes, runas, equipamento e status da criatura que o Shopping vende e o Relatório mostra |
| `ficha-incremento-v1.1.md` (seções 2.1, 2.6, 2.7; LOR-09 a LOR-12) | Catálogo, regras do expediente e saídas por dia, índice e comunicados do RH, terminal e balanço |
| `design/game-brief.md` (Out of scope) | O pedido do terminal como computador com Shopping, Relatório e E-mails |
| `prototypes/necromancia-corporativa/config.js` | Valores do budget, empréstimo, meta e custos do catálogo (fonte única) |

## Acceptance Criteria

> `qa-lead` não consultado: modo solo. Revisar manualmente antes da produção.
> Sem seção de Formulas (tier minimal): os números (budget 100, empréstimo 50, meta +30, custos do catálogo) estão inline nas regras e nos critérios.

**Abrir, fechar e navegar**
1. **GIVEN** o goblin no pátio fora do alcance do Terminal, **WHEN** o jogador clica no Terminal, **THEN** o goblin anda até ele e o desktop abre ao chegar; verba, rodada e estoque ficam iguais.
2. **GIVEN** o desktop aberto, **WHEN** o jogador aperta Esc, **THEN** o terminal fecha e o goblin fica onde estava.
3. **GIVEN** o desktop aberto, **WHEN** o jogador clica no ícone Relatório, **THEN** só o Relatório aparece, em tela cheia; **WHEN** clica em Voltar, **THEN** volta ao desktop.
4. **GIVEN** o desktop aberto, **WHEN** o jogador clica numa estação do pátio, **THEN** nada acontece.
4a. **GIVEN** uma luta em andamento ou uma tela de estação aberta, **WHEN** o jogador clica no Terminal ou aperta E perto dele, **THEN** o desktop não abre.

**Shopping e depósito**
5. **GIVEN** verba 100, **WHEN** compra o Corpo Reforçado (40) no Shopping, **THEN** a verba é 60 e o estoque mostra 1 Corpo Reforçado.
6. **GIVEN** verba 40, **WHEN** compra o Corpo Reforçado (40), **THEN** a compra é aceita e a verba é 0.
7. **GIVEN** verba 15, **WHEN** tenta comprar o Corpo Reforçado (40), **THEN** a compra é recusada, verba e estoque não mudam e o motivo "sem verba" aparece.
8. **GIVEN** a última rodada já concluída, **WHEN** o Shopping é aberto, **THEN** o botão de compra está desabilitado com o motivo "a última rodada já passou".
9. **GIVEN** um item comprado no Shopping, **WHEN** o jogador abre a bancada e o depósito, **THEN** a bancada oferece o item e o depósito o mostra no estoque, sem opção de compra.

**Expediente no painel do desktop**
10. **GIVEN** menos de 5 rodadas concluídas, **WHEN** o jogador vê "Bater ponto", **THEN** está desabilitado com o motivo "só depois da última rodada (n/5)".
11. **GIVEN** 5 rodadas concluídas, **WHEN** o jogador clica em "Bater ponto" e confirma com Enter, **THEN** o balanço abre; **WHEN** aperta Esc na confirmação, **THEN** volta ao desktop sem fechar o dia.
12. **GIVEN** o Dia 2 com verba inconclusiva, **WHEN** o jogador pede empréstimo, **THEN** a verba sobe 50 e um segundo pedido no mesmo dia está desabilitado; no Dia 1 os pedidos são ilimitados; nos Dias 4 e 5 não há empréstimo.
13. **GIVEN** o Dia 6 com verba inconclusiva, **WHEN** 1,5 s se passam, **THEN** o terminal (se aberto) fecha e o balanço mostra "Demissão recomendada".

**Relatório**
14. **GIVEN** uma rodada vencida contra uma onda, **WHEN** o Relatório é aberto, **THEN** há uma linha com a onda, "vitória", os abates e o retorno, e o total do dia bate com a soma das linhas.
15. **GIVEN** caixa 130, budget 100 e nenhum empréstimo, **WHEN** o Relatório é aberto, **THEN** o resultado parcial é +30 e as três diretrizes aparecem (cobrir budget: cumprida; meta de resultado ≥ +30: cumprida; cota: n de 5).
16. **GIVEN** a chave de desenvolvimento desligada, **WHEN** qualquer app é aberto, **THEN** nenhum ponto do índice aparece.

**E-mails**
17. **GIVEN** o início de um dia, **WHEN** o desktop abre, **THEN** o ícone de E-mails mostra marcador e a caixa tem 1 e-mail da Empresa não lido; abrir o e-mail o marca como lido.
18. **GIVEN** um e-mail com 2 ou 3 respostas, **WHEN** o jogador escolhe uma, **THEN** a resposta fica registrada no e-mail e verba, estoque, índice e diretrizes ficam idênticos aos de antes.
19. **GIVEN** uma troca de faixa de eficiência durante o dia, **WHEN** acontece, **THEN** chega um e-mail do RH **e** um recado curto aparece na HUD; nenhum dos dois mostra pontos.
20. **GIVEN** um dia qualquer, **WHEN** o dia termina, **THEN** o colega da Coleta mandou no máximo 1 mensagem e nenhuma repetida.
21. **GIVEN** o Dia 6 com o dia refeito, **WHEN** o jogador volta ao terminal, **THEN** a caixa de e-mails está como estava no começo do dia perdido.

**Entre sistemas**
22. **GIVEN** o terminal aberto, **WHEN** a verba muda por compra ou empréstimo, **THEN** o valor da HUD, do Shopping e do Relatório é o mesmo.

## Open Questions

| # | Pergunta | Dono | Resolver até |
|---|---|---|---|
| 1 | Limite do colega da Coleta de 1 mensagem por dia (provisório): é o certo? | Diretor do jogo | Antes de implementar os e-mails |
| 2 | Que respostas o jogador tem e como o tom do colega muda? | Diretor do jogo + narrativa | Depois do design do colega |
| 3 | O dossiê dos inimigos aparece só no Relatório ou também no Shopping? | Diretor do jogo | Depois do design dos inimigos |
| 4 | Quantos dias de histórico o Relatório guarda? | Diretor do jogo | Antes de implementar o Relatório |
| 5 | Apostas e action clicks na arena viram um app do terminal? | Diretor do jogo | Quando as apostas forem projetadas |
| 6 | Sons do terminal e requisitos de acessibilidade | Áudio e UX | Na pré-produção |
| 7 | Que interações fora do terminal dão profundidade à narrativa? | Diretor do jogo + narrativa | A definir |
| 8 | O Depósito (vista do estoque, regra 5) não tem tela na spec de UX: vira aba "Estoque" no Shopping ou app próprio? | Diretor do jogo + UX | Antes de implementar o Shopping |
