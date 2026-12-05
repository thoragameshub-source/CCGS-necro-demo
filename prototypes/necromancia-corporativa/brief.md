# Game Brief: Necromancia Corporativa (protótipo de navegador)

## In your words
"utilize a ficha-incremento como base" → `game-necromancia-corporativa/ARTEFATO/_logs/discovery/ficha-incremento-v1.1.md`, a fonte de verdade das regras, dos números e do tom.

After play: "a mecanica toda esta fluida, porem a movimentaçao acredito que podemos substituir por uma mecanica point and click onde o personagem se move para os pontos da tela em que ele clicar e ao clicar em uma estaçao ele interagem com ela"

After play: "foi a movimentaçao e no momento a limitação nas mecanicas, para o prototipo esta bom mas para um mvp final o terminal tem que ser algo como um \"computador\" uma area de trabalho onde ele pode acessar o shopping e realizar as compras dos itens para montagem por la, um app de relatorio onde estao as metas e diretrizes para o dia bem como as estatisticas das rodadas, um app de emails onde o usuario pode receber menagens da empresa e interaçoes com o personagem do setor de coleta e etc. alem disso uma evoluçao no game design de lvls, as rodadas devem ter inimigos variados com estatisticas de força, resistencia e vulnerabilidade para assim fazer mais sentido o monter building antes de soltalo na arena, alem de tudo é interessante o desenvolvimento de mecanicas de interaçao na arena como apostas, action clicks e etc. Mas creio que precisamos desenvolver o game art antes de partir para a integraçao da lore e game design mais elaborado"
After play: "realizei o teste e ficou muito bom, bem mais divertido. A dinamica de montagem é bem interessante na montagem e agora a economia fica muito mais dinamica tendo em vista que faz mais sentido os gastos. agora antes de implementar o terminal acho legal rodarmos um /design-system para implementar a mecanica de desmenbramos a bancada em estaçoes para que o game tenha um nivel de progressao entre os dias. entao o objetivo é ter estaçoes como a bancada de junmçao de partes, a bancada de ressureiçao onde as runas sao usadas para ressucitar os corpos montados, e essas duas seriam as bancadas base. Ao progredir os dias a empresa libera novos equipamentos para o seu setor como uma bancada de armamento para equipar itens e equipamentos nos monstros. Uma bancada de alquimia para criar poçoes que podem ser jogadas na arena para recuperar a vida e espectos dos monstros. uma bancada de forja onde voce pode craftar seus proprios itens com materias primas dropadas de caçadores e compradas no shopping adicionando dinamismo entre o crafting entre outras que podemos agregar. E no terminal tera um app de \"manutençao de bancadas\" que servira como uma arvore de habilidades só que para evoluir as bancadas, a cada vitoria voce ganha pontos de melhorias e pode evoluir em ate 3 niveis cada bancada liberando funcionalidades extras em cada uma. Alem disso é interessante possuir uma mecanica de layout de patio onde o player ao receber consegue posicionar as estaçoes pelo patio do seu setor como quiser e pode atravez de um app de planta no seu terminal escolher mudar a posiçao das bancadas pelo mapa (isso da um senso de liberdade e customizaçao para a gameplay podendo ate adicionar uma coletane de miscelaneas que o player pode coletar durante o seu progresso e decorar seu espaço)"

**Pitch:** Um goblin auxiliar de produção monta criaturas reanimadas com a verba da Empresa, solta-as numa arena onde lutam sozinhas e fecha um expediente de cinco rodadas sem ficar sem verba. A Empresa é educada demais para ser honesta.

**Genre:** management-tycoon + auto-battler (com montagem de criaturas na bancada)

**Controls:** point and click. Clique no chão e o goblin anda até lá; clique numa estação e ele vai até ela e usa. Nas telas: W/S e setas escolhem, Enter ou E confirma, Esc fecha.

**Question:** A tensão de risco existe? Com a receita segura (Corpo Reforçado + Runa Instável + Lâmina) sempre vencendo, o dia vira rotina sem decisão? *(hipótese 2 da ficha)*

**Hooks:** A economia é aberta, mas o índice de eficiência é oculto. A sátira educada: a Empresa nunca grita, ela usa eufemismos ("a Empresa fingirá que este dia não aconteceu").

**Intent:** *payoff builds* *(you said: a derrota pesa pouco, o retorno depende da runa)*

## Look and references
- Look: pixel art 2D em 640×360 com grade de 24 px, ampliado em números inteiros. Pátio de pedra escura e ferro, com depósito de caixotes carimbados com a marca sem nome da Empresa, bancada larga, arena redonda gradeada e terminal de ferro com cristal rúnico. O goblin usa um avental grande demais e um crachá em branco. Detalhe de assinatura: o rádio de madeira e latão com a legenda do coach. Tudo desenhado, sem emoji e sem círculos lisos.
- References: *Two Point Hospital* (o painel de dinheiro e o dia), *Super Auto Pets* (a luta automática que mostra a escolha), *Jacksmith* (a bancada rápida).
- View: 2D · Camera: visão superior fixa (`static`, tudo cabe na janela)

## First minute
O goblin acorda no pátio com a verba de 100 e o rádio dizendo "Bom dia, equipe!". Ele clica no depósito, o goblin anda até lá e a tela abre; ele compra um corpo e uma runa. Na bancada, junta as peças e vê a criatura ganhar forma. Na arena, solta a criatura contra três caçadores e assiste à luta automática. O retorno cai na verba, e o rádio comenta a vitória ou a derrota. O primeiro gancho acontece aqui: a runa instável pode render muito mais ou muito menos que o previsto.

## Challenge
A pressão chega na rodada 3 a 5 do Dia 1, quando a verba não cobre mais corpo e runa baratos. No Dia 2 o empréstimo acaba. A partir do Dia 6 a demissão recomendada refaz o dia. Perder uma luta custa a criatura e quase nada no índice. Ficar sem verba é o que dói.

## Core loop
- Compra no depósito com a verba fixa de 100 → monta na bancada → solta na arena (a criatura se perde) → o retorno volta à verba.
- Repete até a quinta rodada, bate ponto no terminal (computador com Shopping, Relatório, E-mails, Manutenção de Bancadas e Planta) e lê o balanço (budget coberto, cota, meta de 30). O índice oculto muda e o RH comenta.
- Leads: input e câmera → management; economia → management; luta → auto-battler; fim do dia → management.

## Goal & fail state
- Fechar o dia cobrindo o budget e batendo a meta de resultado, por cinco dias.
- Falha: verba inconclusiva sem saída. Do Dia 6 em diante isso é "Demissão recomendada" e o dia recomeça. Não há game over definitivo.

## Demo goal
Goal: jam. Uma demo em Godot 4, exportada para web (itch.io), liberada para pré-gameplay. Ela existe para medir tração e decidir se o jogo completo vale o investimento de tempo.
Pergunta da demo: o jogador quer voltar ao dia seguinte, e a receita segura deixa de vencer sempre?
Objetivo comercial: a demo web é a vitrine do jogo completo, pensado para PC e/ou app (Steam e lojas). Ela capta interesse (pré-wishlist) para decidir se há tração que justifique o investimento.
Requisitos de entrega:
- Hospedada de forma simples, em domínio próprio com HTTPS (itch.io só como espelho opcional para descoberta).
- Jogável no navegador do celular em paisagem: toque no lugar de teclado, alvos de toque grandes, aviso "gire o celular" e layout que aguente a barra do navegador.
- Um botão leva a um formulário externo de interesse (pré-wishlist), com texto de consentimento (LGPD).
- Stack da demo: decidida depois de um spike de carregamento e de teste em aparelhos reais (Godot exportado para web, ou evoluir o protótipo web atual); o Godot segue como stack do jogo completo.

### Escopo da demo
- Dentro: expediente de 5 dias; Junção, Ressurreição, Armamento (Dia 2) e Alquimia (Dia 3); Manutenção de Bancadas (3 níveis); terminal com Shopping, Relatório, E-mails (Empresa e colega da Coleta, com respostas) e Planta; índice oculto e RH.
- Fora: Forja e blueprints (Dia 4), decoração, apostas e action clicks, loot e meta-progressão, áudio de produção.
- Riscos da entrega web: o runtime do Godot na web e o `.wasm` podem pesar no carregamento e passar do limite por arquivo de alguns hosts (a verificar); no celular em paisagem a escala inteira em 640×360 deixa o jogo pequeno e a grade de 24 px e o texto de 8 px ficam pequenos para toque; o Safari do iPhone não oferece tela cheia nem travar a orientação para jogos (a verificar).
- Riscos: o colega da Coleta tem pendências de design (`terminal.md`, OQ1 e OQ2: lore, roteiro e cadência); 5 dias com 25 lutas é uma sessão longa e a taxa de conclusão tende a cair.

### Critérios de tração (provisórios, a confirmar)
| Medida | Alvo |
|---|---|
| Testadores que iniciam | 30 ou mais |
| Terminam o Dia 1 | 60% ou mais |
| Chegam ao Dia 3 (Alquimia) | 35% ou mais |
| Terminam os 5 dias | 20% ou mais |
| Nota de diversão (1 a 5) | média 3,8 ou mais |
| Jogariam o jogo completo | 40% ou mais |
| Receita segura vence todos os dias | em menos de 30% das partidas |
| Clicam em pré-wishlist | 10% ou mais de quem termina o Dia 1 |
| Abrem e carregam no celular em paisagem | 90% ou mais das sessões em celular chegam ao primeiro clique |

Sem esses números a demo não decide nada. Se não baterem, não se segue para o jogo completo.

## Features
- [x] Depósito com 6 itens (2 corpos, 2 runas, lâmina, placa), custo e efeito visíveis
- [x] Bancada: junção rápida de corpo, equipamento e runa
- [x] Arena automática: 3 caçadores, turno de 0,6 s, retorno por abates, vitória e runa
- [ ] Expediente: 5 rodadas, bater ponto, balanço, advertência, empréstimo e encerramento incompleto por dia
- [ ] Índice de eficiência oculto, com comunicados do RH nas quatro faixas
- [x] Rádio coach, com legenda e frases de abertura, vitória e derrota (thin stand-in)
- [x] Variação de caçadores por rodada, para testar a hipótese 2 (thin stand-in)
- [x] Movimento point and click: clicar no chão anda até o ponto; clicar numa estação anda até ela e usa
- [x] Criatura modular: torso, membros superiores e inferiores, cabeça, sobressalente, equipamento e runa (6 tipos de peça, runas Físico, Fogo, Gelo e Sombra com gatilhos) — `design/gdd/criatura.md`
- [x] Inimigos com Vida, Força, Resistência, tipo de ataque, fraqueza e resistência (6 inimigos, ondas por tabela de dia e rodada) — `design/gdd/inimigos.md`
- [x] Estações separadas: Junção (monta o corpo), Ressurreição (a runa reanima) e Armamento (Dia 2, equipamento), com minigame opcional de clique na Junção e na Ressurreição — `design/gdd/estacoes.md`
- [x] Terminal como computador: Shopping, Relatório, E-mails, Manutenção de Bancadas (3 níveis por pontos de vitória) e Planta (layout do pátio) — `design/gdd/terminal.md`
- [ ] Alquimia (Dia 3): poções fabricadas e lançadas pelo jogador durante a luta — `design/gdd/alquimia.md`
- [ ] Demo em Godot 4 com export web
- [ ] Telemetria mínima (funil por dia, vitórias por rodada, receita segura) e formulário de feedback
- [ ] Hospedagem em domínio próprio, com HTTPS
- [ ] Jogável no navegador do celular em paisagem (toque, alvos grandes, aviso "gire o celular")
- [ ] Botão de pré-wishlist que abre um formulário externo, com consentimento (LGPD)

## Your systems
- economia aberta com budget fixo · in the slice
- luta automática na arena · in the slice
- índice de eficiência e RH · in the slice
- rádio coach · thin stand-in
- variação de ondas de caçadores · thin stand-in *(guessed)*
- movimento point and click · in the slice
- criatura modular e inimigos com vulnerabilidade · in the slice *(from the GDDs)*
- estações do pátio (Junção, Ressurreição, Armamento) e minigame opcional · in the slice *(from the GDDs)*

## Keep
- a mecânica toda está fluida: compra, montagem, luta e expediente *(you said)*
- a dinâmica de montagem é interessante e a economia ficou mais dinâmica porque os gastos fazem mais sentido *(you said)*

## Avoid
- A palavra "demissão definitiva": não existe demissão definitiva.
- Mostrar os pontos do índice ao jogador. No jogo final eles ficam ocultos.
- Crueldade aberta da Empresa. Ela é sempre *educada*.

## Out of scope
- Apostas e venda de espólios: add it as a feature
- Versão para Steam e lojas de app: grow it (depois do resultado da demo)
- Forja e blueprints (Dia 4) e decoração: grow it (fora da demo; Manutenção de Bancadas, Planta e Alquimia entram na demo, ver Demo goal)
- Interação na arena (apostas, action clicks): add it as a feature
- Game art de produção antes da lore e do game design elaborado: grow it
- Loot, raridades e meta-progressão: grow it
- A "Coleta" e o colega (PER-02), os 4 finais, o nome do protagonista: grow it
- Salário, pensão, save e tutorial: grow it
- Áudio (música e SFX): the one-shot builds without sound

## Build order
1. O dia completo (slice): depósito, bancada, arena, 5 rodadas, balanço e Dia 1 até 3, com o empréstimo e a perda de verba funcionando.
2. Índice oculto, RH e rádio.
3. Variação das ondas e da meta, para ver se a receita segura deixa de vencer sempre.

---
**Kill condition:** se, depois de duas rodadas de ajuste de ondas e meta, a receita segura ainda vencer todos os dias.

**Who it's for / what they feel:** jogador de sátira corporativa que quer pequenas decisões de risco com humor seco.

**Games you love / don't:** Love *Two Point Hospital* (o dia que fecha) e *Super Auto Pets* (a luta que prova a escolha).
