# Ficha de Início — Incremento v1.1 (mecânicas e lore desenvolvidos nas builds 0 a 3)

Complementa `ficha.md` (v1.0, congelada em 2026-11-27, que continua valendo para tudo que este documento não altera). Os campos abaixo substituem ou acrescentam às seções B, C, D, E e J da ficha. Líder: Mario Sergio · Data: 2026-12-03 · Estado do jogo: build-3 em playtest (5 metas aguardando decisão).

**Legenda de status:** ✅ jogado e aprovado no playtest · 🔧 implementado, aguardando playtest · 💡 ideia escrita, não jogada · ❔ em aberto (decisão do diretor pendente).

**Para quem vai usar este documento em outro setup:** os números abaixo são os valores atuais do protótipo (`entidades.json`, `itens.csv`, `inimigos.csv`) e são ponto de partida, não verdade. Os dois "primeiros passos" mais importantes estão no fim (seção 7).

---

## 1. O que já foi construído e aprovado (resumo)

| Build | Foco | Resultado |
|---|---|---|
| 0 | Greybox de produção: depósito, bancada, arena, primeiro lote | ✅ loop de compra → montagem → arena rodando |
| 1 | Expediente: budget fixo, 5 rodadas obrigatórias, bater ponto, balanço, advertência, empréstimo, encerramento incompleto | ✅ "fluido"; textos aprovados |
| 2 | Avaliação: índice de eficiência oculto, comunicados do RH, demissão recomendada com reinício do dia (Dia 6) | ✅ M2-01 a M2-05 feitas no playtest de 2026-12-01 |

Feedback consistente do diretor nos playtests: "fluido", "atendeu às expectativas". Pedido para o próximo passo: mais lore, HUD lapidado e assets.

---

## 2. Mecânicas desenvolvidas (acrescenta à seção C)

A economia em dinheiro é **sempre aberta** ao jogador. Só a pontuação de eficiência (item 2.7) é oculta no jogo final; hoje é exibida porque o jogo está em desenvolvimento.

### 2.1 Orçamento diário e compras no depósito ✅
- Todo dia começa com o mesmo **budget fixo** (100). Estoque vazio, bancada livre.
- Compra desconta da verba e soma ao estoque. Recusada sem verba, depois da última rodada ou com o dia encerrando.
- Catálogo atual (6 itens):

| Item | Família | Custo | Efeito |
|---|---|---:|---|
| Corpo Remendado | parte | 15 | vida 70, dano 8 |
| Corpo Reforçado | parte | 40 | vida 100, dano 10 |
| Runa Básica | runa | 10 | multiplicador de dano 1,0; retorno ×1,0 |
| Runa Instável | runa | 20 | dano varia de ×0,4 a ×1,8; retorno ×1,5 |
| Lâmina Enferrujada | equipamento | 20 | +3 de dano |
| Placa de Ferro | equipamento | 20 | +30 de vida |

### 2.2 Circulação em visão superior 2D ✅/🔧
- O avatar (goblin) anda com WASD ou setas entre quatro pontos: **depósito, bancada, arena e terminal**. Interação com **E** ao alcance; **Esc** fecha a tela.
- Destaque das estações 🔧: o ponto ganha contorno e o nome aparece acima dele quando o mouse passa ou o avatar chega perto; o mouse nunca aciona nem move.

### 2.3 Estações de fabricação ✅
- Telas dedicadas (inspiradas em Jacksmith): junção do corpo, equipamento e runa na bancada. Rápidas, sem minigame punitivo. A criatura ganha forma, atributos e runa visíveis.

### 2.4 Arena automática ✅
- A criatura luta sozinha contra uma onda de 3 caçadores (vida 30, dano 13), turno de 0,6 s. O jogador não controla nada durante a luta.
- A criatura se perde depois de cada luta, vencendo ou não.

### 2.5 Retorno da arena ✅ (substitui "espólios e apostas" na build atual)
- Retorno = (caçadores abatidos × 15 + 20 se vencer) × multiplicador da runa, arredondado ao inteiro mais próximo.
- Derrota ainda paga pelos abatidos; nenhum abate paga zero. **Apostas e venda de espólios à parte ainda não existem** (ver seção 6).

### 2.6 Expediente e fechamento do dia ✅
- **Cota de produção:** 5 rodadas obrigatórias por dia. Uma rodada conta quando a luta termina, com vitória ou derrota.
- **Bater ponto:** só depois da última rodada, por escolha do jogador, com confirmação, no terminal.
- **Verba inconclusiva:** com linha livre e rodadas por fazer, quando a verba somada ao estoque não completa o corpo e a runa mais baratos. Acende uma luz própria no terminal.
- **Saídas da verba inconclusiva (variam por dia):**

| Dia | Empréstimo (50) | Encerramento incompleto |
|---|---|---|
| 1 | ilimitado | não |
| 2 e 3 | 1 pedido | sim |
| 4 e 5 | nenhum | sim |
| 6 em diante | nenhum | não: **game over** (demissão recomendada) |

- **Balanço:** resultado do dia = caixa no fechamento − budget fixo − empréstimo recebido. Aplica três diretrizes: **cobrir o budget** (resultado ≥ 0), **cota de produção** e **meta de resultado** (≥ 30). A Empresa recolhe sobra e estoque e completa a falta do budget do dia seguinte, registrando-a.
- **Advertência:** no máximo uma por dia, quando o budget não é coberto. Não tira verba nem demite; tira pontos do índice.

### 2.7 Índice de eficiência (oculto no jogo final) ✅
- Índice de 0 a 100, começa em 50. Pontuam só fatos: rodada vencida +2, rodada perdida −1 (a derrota pesa pouco), budget coberto +2, meta cumprida +5, advertência −10, empréstimo −2 (Dia 1) ou −4, encerramento incompleto −18 (de propósito pior que advertência + empréstimo, para abandonar não sair mais barato).
- **Quatro faixas** com reação do RH: Em observação (0, notificação), Abaixo do esperado (25, notificação), Dentro do esperado (45, neutra), Destaque (70, elogio). A faixa cai ao cruzar o mínimo e só sobe com folga de 3 pontos (evita oscilar).
- Reação só ao mudar de faixa, durante o dia (aviso curto) e no balanço (comunicado formal). **Nunca muda pontos, verba nem advertências.**
- Existe uma chave de desenvolvimento (`exibir_desenvolvimento`) que liga e desliga a exibição sem mudar o cálculo.

### 2.8 Demissão recomendada e reinício do dia ✅
- A partir do Dia 6, a verba inconclusiva fecha o dia sozinho (após 1,5 s); o balanço mostra "Demissão recomendada" e o botão de recomeçar. O dia é refeito com índice e históricos voltando ao começo do dia. Tentativas ilimitadas; **não há demissão definitiva**.

### 2.9 Camada nova da build 3 🔧
- **Rádio coach do pátio:** legenda junto do rádio na abertura do dia e ao fim de cada rodada. Frases diferentes para vitória e derrota, nunca repete a anterior, some em 6 s. Sem áudio e sem efeito em verba, pontos ou diretrizes; não abre tela nem responde a E.
- **Animação por spritesheet:** caminhada do goblin por lado, brilho do terminal, trabalho das estações com a tela aberta (8 quadros por segundo). Sem arquivo, vale a imagem parada.
- **HUD em cena, três áreas fixas:** verba com ícone, placar do dia e recado da Empresa com o comunicado do RH.

### 2.10 Riscos de design que o protótipo já mostrou
- **Receita dominante:** Corpo Reforçado + Runa Instável + Lâmina tende a ser a escolha de menor risco para bater a meta. A pressão pode sumir. *A resolver no balanceamento.*
- **Meta de resultado:** com os valores atuais, a receita segura cobre o budget e bate a meta; a intenção é que a meta exija risco.
- **Índice satura em poucos dias** com a receita segura.
- **Repetir o dia** a partir do Dia 6 pode cansar em vez de pressionar.
- **Variabilidade das rodadas:** hoje toda rodada tem a mesma onda; falta variação de caçadores.

---

## 3. Lore desenvolvida (acrescenta à seção D)

### 3.1 O que continua canon da ficha v1.0
Premissa, tom, regras do mundo e os quatro personagens-voz não mudaram. Regras que nunca mudam: capitalismo tardio medieval; educação privada inacessível às castas baixas; goblins de vida curta e ninhadas grandes expulsos aos 4 anos; necromancia como indústria de insumos descartáveis.

### 3.2 Elementos de lore (catálogo atual)

| ID | Tipo | Nome | O que é | Status |
|---|---|---|---|---|
| LOR-01 | facção | **A Empresa** | Empregadora. Fala por terminais, metas e relatórios. Dá o mesmo budget todo dia, fica com toda a sobra e, se o dia der prejuízo, "cobre" a diferença e anota. Avalia a eficiência sem mostrar a nota. Depois do período de crédito, deixa de emprestar. Ganha uma **marca simples, sem nome nem letras**, que carimba moedas, caixotes e papéis | ✅ regras; 💡 marca |
| LOR-02 | lugar | **Pátio da empresa / setor de batalhas** | Terminal, depósito, bancada e arena. Visual: piso de pedra escura e ferro; depósito de caixotes carimbados; bancada larga de junção; arena redonda gradeada; cada um com silhueta própria | ✅ recorte; 🔧 visual |
| LOR-03 | lugar | Fronteira humano/não-humano e arredores da capital | Onde fica a empresa | ❔ só nome |
| LOR-04 | lugar | Pensões coletivas | Moradia cara e precária do protagonista | ❔ só nome |
| LOR-05 | facção | Caçadores de monstros | Ondas de inimigos na arena (hoje 1 tipo genérico) | ✅ recorte |
| LOR-06 | evento | **A "Coleta"** | Origem sombria das partes da fábrica, revelada aos poucos pelo colega | 💡 adiado pelo diretor |
| LOR-07 | objeto | Insumos de linha | Partes, equipamentos e runas descartáveis, de origem não explicada | 🔧 |
| LOR-08 | criatura | Produto reanimado | Criatura montada na bancada, ativada por runa, que luta sozinha e se perde | ✅ |
| LOR-09 | objeto | **Terminal de expediente** | Por onde a Empresa libera a verba, lista as diretrizes, empresta e encerra o dia. Visual: púlpito de ferro com tela de cristal rúnico | ✅ regras; 🔧 visual |
| LOR-10 | objeto | **Balanço do dia** | Relatório com diretrizes, recolhimento e advertências, formato de documento | ✅ |
| LOR-11 | objeto | **Prontuário de eficiência** | Ficha interna em que a Empresa anota cada fato do funcionário. É da Empresa; o jogador não o lê no jogo final | ✅ |
| LOR-12 | objeto | **Comunicados do RH** | Notificação, elogio e versões formais no balanço. Custam nada à Empresa e não revelam a nota | ✅ |
| LOR-13 | evento | **Demissão recomendada** | No fim do período de crédito, sem verba no meio do expediente, o RH recomenda a demissão; o pedido fica sem assinatura e o dia é refeito | ✅ |
| LOR-14 | objeto | **Rádio do pátio** | Aparelho que a Empresa deixa ligado, sintonizado no programa do rádio coach; ninguém consegue desligar. Caixa de madeira e latão com cristal rúnico | 🔧 |

### 3.3 Personagens

| ID | Quem | Voz | Como aparece hoje |
|---|---|---|---|
| PER-01 | **Auxiliar de produção** (jovem goblin; nome e sub-raça em aberto) | juvenil, ingênua, franca | Avatar do jogador. Avental de linha grande demais e crachá em branco: a Empresa não preencheu o nome. Arco: da ingenuidade à percepção da exploração, ganhando ironia e franqueza crua, rumo a 1 dos 4 finais |
| PER-02 | **Colega da "Coleta"** | seca, cínica, mordaz | Ainda não aparece no jogo. Troca queixas e conversas mórbidas, revela o sentido sombrio da coleta e puxa as ramificações dos finais |
| PER-03 | **A Empresa / Gestão e RH** | corporativa, eufemística, cínica | Terminais, relatórios, comunicados. Trata o recolhimento como favor e a advertência como "oportunidade de desenvolvimento"; o elogio como remuneração suficiente |
| PER-04 | **Locutor do rádio coach** | vibrante, motivacional, desconectada | Só voz, pela legenda do rádio. Meritocracia vazia; soa mais oco conforme o sistema espreme o protagonista. Nunca cita a nota de eficiência |

### 3.4 Missões jogadas (como enredo do expediente)
- **MIS-01 Primeiro lote** ✅: receber verba, comprar, montar, soltar, ver o resultado, decidir de novo.
- **MIS-02 Primeiro expediente** ✅: budget, diretrizes, rodadas obrigatórias, bater ponto (ou encerrar de forma incompleta), balanço, dia seguinte.
- **MIS-03 Período de avaliação** ✅: trabalhar sob avaliação, perceber pelos comunicados do RH como a Empresa o vê e atravessar o fim do crédito sem ficar sem verba.

### 3.5 Linha do tempo (o que acontece, em ordem)
1. Antes do jogo: o protagonista é expulso de casa aos 4 anos e aceita a vaga.
2. Dia 1: primeiro expediente, budget liberado pelo terminal, empréstimo à vontade.
3. Dias 2 a 5: o crédito encolhe (1 pedido, depois nenhum); o encerramento incompleto vira a saída.
4. Dia 6 em diante: acabou o período de crédito; sem verba no meio do expediente, a demissão é recomendada e o dia se repete.

### 3.6 Textos já escritos (amostra de voz, em `textos.csv`)
**Rádio, abertura do dia:** "Bom dia, equipe! Um dia novo é uma verba nova. Sorriam: a Empresa está ouvindo." · "Aqui é o Coach da Manhã! Hoje o seu melhor é o mínimo, e o mínimo é o nosso máximo!" · "De pé, campeões! Quem produz sem reclamar já está sendo reconhecido, em espírito."
**Rádio, rodada vencida:** "A Empresa agradece o seu empenho com uma salva de palmas, que não será cobrada." · "É isso aí! Sucesso é só persistência com boa iluminação. Parabéns, campeão!"
**Rádio, rodada perdida:** "Não foi uma derrota, foi um aprendizado de custo elevado! Levantem a cabeça!" · "Cair faz parte! Só não façam disso um hábito, que hábito sai caro."
**RH, notificação:** "Há espaço para melhorar. Bastante espaço."
**RH, elogio:** "Excelente trabalho. Considere-se remunerado."
**RH, notificação formal:** "Sua atuação de hoje abriu novas oportunidades de desenvolvimento. A Empresa não cobrará por elas."
**RH, demissão recomendada:** "Faltou verba no meio do expediente e o RH recomenda a sua demissão. O pedido ficou sem assinatura: o dia será refeito, e a Empresa fingirá que este não aconteceu."

**Padrão de humor a manter:** a Empresa nunca é cruel de forma aberta; ela é *educada*. A crueldade está no eufemismo ("oportunidade de desenvolvimento", "salva de palmas que não será cobrada", "a Empresa fingirá que este dia não aconteceu").

### 3.7 Perguntas de lore ainda em aberto (decisões do diretor)
- Os 4 finais e como cada um é desbloqueado (o MVP leva só 1 desfecho funcional). Adiado.
- O que é de fato a "Coleta" e se LOR-06 vira canon. Adiado.
- Salário do protagonista e pensão (LOR-04) separados da verba. Já definido: a verba é da Empresa e serve só à operação. Adiado.
- Nome e sub-raça do protagonista. Goblin genérico por enquanto.
- A demissão recomendada um dia vira demissão de verdade em um final? Sem prazo.

---

## 4. Direção de arte já definida e entregue (acrescenta à seção E)

- **Base:** resolução virtual 640×360, grade de 24 px, ampliada 2× (janela 1280×720) ou 3× (1920×1080). A interface (HUD, telas, balanço) segue em 1280×720.
- **Entregue por arquivo (nome do pedido na pasta `assets/`, sem mudar código):** 18 PNG: piso e parede do pátio, depósito, bancada, arena, terminal (com brilho), goblin de quatro lados, ícone da verba, rádio, e as animações de caminhada e de trabalho.
- **Divergências aceitas:** goblin em 48×48 (o pedido era 24×32), depósito em 72×56 (o pedido era 48×48; a colisão ficou em 72×48 para caber na grade).
- **Placeholder marcado ("PH")** enquanto não há arquivo. O dia é jogável com nenhum, alguns ou todos os arquivos.
- **Animação:** PNG horizontal com quadros do tamanho da imagem parada, em laço, 8 quadros por segundo.
- **Pedidos de arte abertos hoje:** 8 de 16 (bancada, depósito e arena com prioridade menor).

---

## 5. O que o processo ensinou (acrescenta aos aprendizados da ficha)

| Aprendizado | Evidência |
|---|---|
| Uma meta jogável por vez, revisada por um agente leve, mantém o ritmo e o jogo sempre abrindo | 3 builds fechadas, build headless com 25 etapas verdes |
| Nenhum número de balanceamento no código; tudo em `entidades.json`, `itens.csv`, `inimigos.csv`, `textos.csv` | Tudo acima é ajustável sem tocar no código |
| Sistemas só conversam por eventos (rádio, índice e RH escutam; ninguém chama ninguém) | Rádio e animação entraram sem mexer em verba, pontos ou diretrizes |
| Arte por arquivo com placeholder marcado desacopla arte de código | M3-03 e M3-04 |
| **Git LFS:** todos os `*.png` e áudios vão para o LFS; quem clona sem `git lfs install` vê só placeholders | Problema real do colega em 2026-12-02 |
| Pôr a história antes da meta (incremento a cada abertura) pautou arte e features | Rádio, marca da Empresa e visual do pátio nasceram do incremento da build 3 |

---

## 6. Fora do que já foi construído (para o setup novo decidir)

Hoje **não existe** no jogo, embora a ficha v1.0 prometa:
- Apostas da arena e venda de espólios à parte (o retorno hoje é só por abates, vitória e runa).
- Loot, raridades, desbloqueio progressivo de partes, equipamentos e runas (a meta-progressão está "a confirmar").
- Mais de um tipo de caçador, ondas diferentes por rodada, variação de dificuldade por dia.
- Salário, pensão e custo de vida no fechamento.
- Colega da "Coleta" e qualquer diálogo com personagens.
- Os 4 finais (nenhum desfecho funcional ainda).
- Save (fechar o jogo zera dia e histórico).
- Áudio (música e SFX).
- Tutorial (decisão de fazer uma build própria).

---

## 7. Hipóteses a testar no próximo setup (o MVP)

1. **Diversão além do sistema.** Os playtests aprovaram o *funcionamento*, mas ninguém ainda registrou diversão, ritmo ou estilo com palavras. A primeira meta do MVP deve incluir um playtest com 2 pessoas fora do time, em 1 minuto (a validação pendente do DIS-43).
2. **A tensão de risco existe de verdade?** Se a receita segura sempre vence, o jogo vira rotina sem decisão. Testar: variar as ondas de caçadores e fazer a meta de resultado exigir a Runa Instável ou equipamentos diferentes.
3. **A sátira sustenta 3 a 5 dias sem repetir.** O rádio tem 3 frases por situação e já repetiria em poucas rodadas. Medir quantas frases por situação o jogador aguenta antes de notar repetição.
4. **O reinício do dia (Dia 6) cansa ou pressiona?** Decidir se vira demissão de verdade em um final.
5. **A economia aberta + índice oculto funciona** sem o jogador ver os pontos? Hoje o índice aparece só por ser desenvolvimento.
6. **Ordem de corte se atrasar** (da ficha v1.0, mantida): variações extras de telas e animações; eventos narrativos paralelos e polimentos; reduzir os dias do ciclo de 5 para 3.

---

## 8. Entradas de produção para o setup novo

- **Engine e estrutura:** Godot 4.4.1, GDScript, cenas 2D. O código do protótipo está em `ARTEFATO/jogo/` e a documentação em `SOURCE/`. Os números estão na camada viva (`SOURCE/04-dados-de-design/`).
- **Consumo do pipeline atual** (para comparar custo): ver `ARTEFATO/_logs/relatorio-tokens.md`.
- **Pré-requisito para a equipe:** instalar o Git LFS antes de clonar (`git lfs install` e `git lfs pull`).

## Lore

Em um continente de fantasia medieval atravessado pela fronteira entre humanos e não-humanos/demi-humanos, a economia funciona sob a lógica implacável do lucro máximo e da precarização extrema. Toda instituição de ensino é privada e inacessível às castas mais baixas, empurrando a base da pirâmide para o trabalho braçal sem qualificação.Entre os goblins (cuja sub-raça ainda é aberta para definição), a saturação da proliferação tradicional chocou-se com o custo proibitivo de criar filhos nesse sistema: enquanto a população geral reduz nascimentos por inviabilidade financeira, famílias goblins mantêm ninhadas grandes e transformaram a expulsão aos 18 anos em regra cultural de sobrevivência doméstica. Sem casa, rede de apoio ou formação, o protagonista é lançado à própria sorte nos arredores da capital, faminto e à beira do colapso, caçando qualquer vaga de operário.O Recrutamento e a Descoberta da EmpresaNa zona fronteiriça da cidade central, exausto e sem perspectivas, o protagonista encontra um folheto rasgado com promessas corporativas vazias:"Precisando de um emprego? Não tem formação nem experiência? A sua maior OPORTUNIDADE está aqui! Nossa empresa, considerada uma das melhores do país para os colaboradores, está contratando pessoas como você."Sem ler o nome da empresa nem desconfiar do tom publicitário, ele aceita a vaga de "Auxiliar de produção". No primeiro dia, é encaminhado ao pátio do setor de batalhas e recebe um comunicado do Departamento de Pessoas apontando para o terminal de sua estação de trabalho, com a ordem em caixa alta: "CUMPRA SUAS METAS OU SERÁ DESPEDIDO IMEDIATAMENTE" — e, no rodapé em fonte minúscula: "tudo é substituível".Ali se revela o negócio: uma corporação macabra de necromancia que trata cadáveres, monstros e trabalhadores como insumos descartáveis, operando sob a cartilha de que não existem leis trabalhistas e de que o indivíduo é o único responsável pelo próprio sucesso (ou pela própria falência na "negociação" com os patrões).Rotina Diária, Mecânicas e os 3 Pilares em JogoA narrativa se desenrola em ciclos diários em visão superior 2D, unindo a rotina sufocante e o fechamento de contas no estilo Papers, Please com a circulação entre estações e o ritmo de produção de The Escapists e Jacksmith.   1. Rotina Diária com Pressão CorporativaOrçamento curto e relatórios cruéis: Cada dia começa com um budget restrito e metas de desempenho. Ao fim do turno, o relatório diário escancara o abismo entre o que o auxiliar gerou de lucro para a empresa (XXXXX) e a migalha que recebeu de pagamento (X), muitas vezes mal cobrindo o custo das pensões (dormitórios coletivos caros e precários para trabalhadores).E-mails, RH satírico e acúmulo de funções: O contato humano direto é raro; a comunicação acontece por e-mails no terminal no início e no fim do dia. Memorandos do RH destilam cinismo corporativo — como celebrar o "Dia das Mulheres" permitindo que funcionárias "trabalhem mais turnos como recompensa" — enquanto gestores elevam quotas e empurram novas funções fora do cargo original sem aumento salarial.O rádio coach: O único "apoio" motivacional disponível é um programa de rádio de coaching empreendedor que prega meritocracia absoluta ("basta trabalhar duro para ascender de vida"), discurso que vai ruindo conforme o jogador enxerga as engrenagens reais do sistema.2. Linha de Montagem de NecromanciaCompras e chão de fábrica: Com o orçamento diário, o auxiliar adquire no depósito partes de corpos de monstros, equipamentos, melhorias e runas, circulando entre as estações em visão superior 2D sem perder o ritmo do turno.Estações estilo Jacksmith: Em vez de menus genéricos ou minigames punitivos, cada máquina abre uma tela de interação direta e ágil — para juntar partes compatíveis, equipar a criatura e aplicar runas de ressurreição que definem atributos e habilidades.3. Retorno de Risco na Arena e o Plot MacabroEspólios e apostas: As criaturas finalizadas entram na arena de forma automática contra ondas de caçadores de monstros. A empresa lucra com a venda dos itens dropados e com o sistema de apostas sobre os combates, pressionando o jogador a equilibrar receitas seguras e montagens arriscadas sob orçamento apertado.   O colaborador da "Coleta" e os 4 finais: A única conversa diária de desabafo e queixas mórbidas acontece com um colega do setor de "Coleta" — que, em uma necromancia corporativa, carrega um significado cada vez mais sombrio à medida que o plot avança. Essas trocas alimentam o mistério por trás das operações da empresa e conduzem a 4 finais possíveis (por exemplo: ascensão cínica dentro do sistema, colapso/descarte como insumo, ruptura/fuga da engrenagem ou exposição/subversão do esquema).Como Isso Sustenta o Game DesignFoco no chão de fábrica (anti-pilares): O jogador não gerencia a diretoria nem controla o monstro manualmente na arena; a tensão nasce de decidir rápido com poucos recursos, montar na estação e observar o resultado real contra os caçadores.   Fio condutor entre mecânica e história: Cada dia ruim no relatório, cada e-mail abusivo e cada conversa com o coletor não são apenas "lore" solta — eles dão peso emocional às escolhas de orçamento, risco na arena e avanço dos dias.