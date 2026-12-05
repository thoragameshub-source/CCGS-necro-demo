# UX Spec: Terminal (Desktop e apps)

> **Status**: In Review
> **Author**: user + ux-designer
> **Last Updated**: 2026-12-05
> **Journey Phase(s)**: Expediente: preparar e fechar o dia (jornada não documentada)
> **Platform Target**: Web (desktop e celular em paisagem); toque e mouse iguais, teclado como atalho
> **Template**: UX Spec

---

## Purpose & Player Need

O terminal é o computador do expediente. O jogador prepara o dia (compra insumos, melhora e reposiciona estações, lê diretrizes e e-mails) e fecha o dia (bater ponto, pedir empréstimo, encerrar incompleto).

- **Necessidade:** decidir rápido o que comprar e melhorar, sem perder tempo na interface. A lentidão burocrática mora só no texto da Empresa.
- **Fantasia:** perceber, relatório a relatório e e-mail a e-mail, o quanto a Empresa é educada ao espremer você.
- **Falha da tela:** compra errada por toque mal acertado, botão desabilitado sem motivo claro, ou terminal que parece lento.

---

## Player Context on Arrival

- Chega entre as rodadas, no pátio, depois de ver a onda ou com a verba apertada.
- Estado típico: planejando e sob pressão de verba. No Dia 1 não conhece nada; do Dia 6 em diante pode estar com a verba inconclusiva.
- Abre a qualquer hora, fora da luta e sem tela de estação aberta.

---

## Navigation Position

- Pátio → Terminal (Desktop) → um app por vez (Shopping, Relatório, E-mails, Manutenção de Bancadas, Planta).
- Do Desktop também se chega à Confirmação de ponto e ao Balanço (fim do dia).
- Profundidade máxima 3 níveis (pátio → desktop → app, ou → e-mail aberto).
- Não pausa o jogo e não consome tempo; só consome a entrada enquanto aberto.

---

## Entry & Exit Points

| Entrada | Origem | Dado levado |
|---|---|---|
| Toque ou clique na estação Terminal; E ou Enter perto dela | Pátio | nenhum (o goblin anda até lá) |
| Voltar de um app | App aberto | volta ao Desktop com o mesmo estado |

| Saída | Destino | Condição |
|---|---|---|
| Voltar (40×40) ou Esc | Pátio (do Desktop) ou Desktop (do app) | sempre |
| Bater ponto → Confirmar | Balanço | só depois da última rodada |
| Encerrar incompleto → Confirmar | Balanço | só com verba inconclusiva e conforme o dia |
| Dia 6+ com verba inconclusiva e terminal aberto | Balanço "Demissão recomendada" | o terminal fecha sozinho e o dia fecha em 1,5 s |

---

## Layout Specification

### ASCII Wireframe

Todos os apps usam a moldura P5: barra de estado 40 px, conteúdo 280 px, barra de ações 40 px. Proporção aproximada (1 coluna ≈ 10 px).

```text
DESKTOP
┌────────────────────────────────────────────────────────────────┐
│ ◄ Verba 120 · Rodada 2/5 · ● luz de verba                      │ 40
├────────────────────────────────────────────────────────────────┤
│ ┌────────┐ ┌────────┐ ┌────────┐   ┌──────────────────────┐    │
│ │Shopping│ │Relatór.│ │E-mails●│   │ PAINEL DE EXPEDIENTE │    │
│ └────────┘ └────────┘ └────────┘   │ Dia 2 · Cota 3/5     │    │
│ ┌────────┐ ┌────────┐              │ Verba: ok            │    │
│ │Manuten.│ │ Planta │              │ Empréstimo: 1 pedido │    │
│ └────────┘ └────────┘              └──────────────────────┘    │ 280
│ motivo do botão desabilitado (P7)                              │
├────────────────────────────────────────────────────────────────┤
│ [Bater ponto] [Pedir empréstimo (50)] [Encerrar incompleto]    │ 40
└────────────────────────────────────────────────────────────────┘

SHOPPING
│ ◄ Verba 120 · Rodada 2/5                                       │
│ [Peças][Runas][Equip.][Ingred.][Material]   (abas 40 px)       │
│ ┌ lista (5 linhas de 40) ──────────┐ ┌ detalhe fixo ─────────┐ │
│ │ Braço de esqueleto      10       │ │ nome, custo, efeito   │ │
│ │ Perna de esqueleto      10       │ │ em estoque: 2         │ │
│ │ ...                     ▲ ▼      │ │                       │ │
│ └──────────────────────────────────┘ └───────────────────────┘ │
│ motivo (ex.: "a última rodada já passou")                      │
│ [Comprar (10)]                                                 │

RELATÓRIO
│ [Hoje][Onda][Dias]                                             │
│ Hoje: 3 diretrizes com resultado parcial; rodadas do dia       │
│   (linha: onda, V/D, abates, retorno) e total                  │
│ Onda: 3 cartões do dossiê (nome, Vida, Força, Resist.,         │
│   ícone de ataque, marcas de fraqueza/resistência)             │
│ Dias: resultado e advertência por dia anterior                 │

E-MAILS (lista)                       E-MAILS (leitura, tela cheia)
│ ● Empresa  Abertura do dia 2 │      │ ◄ Voltar à lista                │
│   Colega   Re: pó de osso    │      │ De / Assunto                    │
│   RH       Comunicado        │      │ texto 12 px, ~11 linhas         │
│ (6 linhas de 40, ▲ ▼)        │      │ [Resposta 1] (40, linha inteira)│
                                      │ [Resposta 2]  [Resposta 3]      │

MANUTENÇÃO DE BANCADAS
│ ◄ Verba 120 · Pontos 2                                         │
│ ┌ estações liberadas (linhas 40) ──┐ ┌ níveis da estação ────┐ │
│ │ Junção          N1/3   1 pt      │ │ N1 +10% Vida ✓        │ │
│ │ Ressurreição    N0/3   1 pt      │ │ N2 ...   N3 ...       │ │
│ └──────────────────────────────────┘ └───────────────────────┘ │
│ [Melhorar (1 pt)]                                              │

PLANTA
│ ◄ Pontos 2                                                     │
│ ┌ mapa do pátio em escala, grade de células ≥ 24 px ─────────┐ │
│ │ estações como plantas baixas coloridas                     │ │
│ └────────────────────────────────────────────────────────────┘ │
│ motivo ("posição inválida")                                    │
│ [Confirmar posição] [Cancelar]                                 │

CONFIRMAÇÃO DE PONTO (modal sobre o Desktop)
│        "Bater ponto e encerrar o dia?"                         │
│        [Voltar]                  [Confirmar]                   │
```

### Layout Zones

- **Barra de estado (40 px):** Voltar 40×40 à esquerda, verba, rodada, luz de verba inconclusiva e, nos apps de melhoria, os pontos. Aparece em todo app.
- **Conteúdo (280 px):** varia por app, como nos wireframes.
- **Linha de motivo (P7):** 16 px acima da barra de ações; só ocupa espaço quando há botão desabilitado.
- **Barra de ações (40 px):** ações do app. No Desktop, as 3 saídas do expediente.
- **Decisões de layout:** as saídas do expediente ficam na barra de ações do Desktop (alcance fácil, confirmação evita toque errado); o e-mail aberto ocupa a tela cheia (texto de 12 px não cabe em painel de 264 px); o Shopping mostra 5 linhas por página porque as abas ocupam 40 px.

### Component Inventory

| Componente | Padrão | Onde |
|---|---|---|
| Ícone de app (96×64, alvo ≥ 40) | P2 | Desktop |
| Aba (40 px) | P12 | Shopping, Relatório |
| Lista selecionável + detalhe | P6 | Shopping, E-mails, Manutenção |
| Botão com motivo | P7 | todos |
| Botão de resposta pronta | P2, P6 | E-mails (leitura) |
| Mapa com objetos arrastáveis | P11 | Planta |
| Modal de confirmação | P13 | Confirmação de ponto |

### Information Hierarchy

1. Verba e luz de verba (sempre na barra de estado).
2. A seleção atual com custo e efeito.
3. O botão de ação e, se desabilitado, o motivo.
4. Texto de lore (e-mails), que nunca bloqueia a decisão.

---

## States & Variants

**Desktop: botões do expediente** (o motivo aparece na linha P7 quando desabilitado)

| Botão | Habilitado quando | Motivo se desabilitado |
|---|---|---|
| Bater ponto | depois da última rodada | "faltam rodadas" |
| Pedir empréstimo (50) | verba inconclusiva e ainda há pedidos no dia (Dia 1 ilimitado; Dias 2 e 3: 1; Dias 4 e 5: nenhum) | "a verba é suficiente" ou "sem pedidos neste dia" |
| Encerrar incompleto | verba inconclusiva, Dias 2 a 5 | "a verba é suficiente" ou "indisponível neste dia" |

- **Luz de verba:** apagada com verba suficiente; pulsa, com o texto "inconclusiva" ao lado (não só cor), quando inconclusiva. Acende na hora, com o desktop aberto.
- **Ícone E-mails:** ponto vermelho pulsante enquanto houver mensagem não lida; fixo com `prefers-reduced-motion`.
- **Dia 6+ com verba inconclusiva:** o terminal fecha sozinho e vai ao Balanço "Demissão recomendada" em 1,5 s.
- **Empréstimo e a verba volta a bastar:** o painel recalcula; Pedir empréstimo e Encerrar voltam a desabilitar.

**Shopping**

| Estado | Comportamento |
|---|---|
| Abas | Peças e Runas sempre; Equip. a partir da liberação do Armamento (Dia 2); Ingred. a partir do Dia 3; Material a partir do Dia 4. Aba não liberada não aparece. |
| Compra aceita | O item pisca; o estoque no detalhe sobe e a verba desce no mesmo quadro. Verba igual ao custo é aceita. |
| Compra recusada | Botão treme e o motivo aparece escrito: "falta verba" ou "a última rodada já passou". |
| Aberto depois da última rodada | Itens visíveis; "Comprar" desabilitado com o motivo. |
| Sem seleção | "Comprar" desabilitado: "escolha um item". |

**Relatório**

| Estado | Comportamento |
|---|---|
| Aba Hoje, antes da 1ª rodada | Diretrizes com resultado parcial; "nenhuma rodada ainda" na lista. |
| Aba Onda | Dossiê de 3 cartões. Sem dados de inimigo, só o nome da onda. |
| Aba Dias, no Dia 1 | "sem dias anteriores". |
| Índice de eficiência | Nunca aparece (a chave de desenvolvimento mostra pontos só aqui e na HUD). |

**E-mails**

| Estado | Comportamento |
|---|---|
| Caixa vazia | "Nenhuma mensagem". |
| Linha não lida / lida | Negrito + marcador "●" / texto normal (não só cor). Mais recente primeiro; Empresa antes do colega se chegarem juntos. |
| Leitura com respostas | 2 a 3 respostas prontas; tocar registra a resposta (2 toques só em toque, P2). |
| Respondido | A resposta escolhida aparece no texto e os botões somem. Só registro: não muda verba, estoque, índice nem arena. |
| E-mail informativo (RH) | Sem respostas. |
| Colega sem mensagens | Silêncio; nada novo aparece. |

**Manutenção de Bancadas**

| Estado | Comportamento |
|---|---|
| Estação não liberada | Não aparece. |
| Nível máximo (N3) | "Melhorar" desabilitado: "nível máximo". |
| Sem pontos | "Melhorar" desabilitado: "sem pontos". |
| Melhoria aceita | Níveis do detalhe marcam ✓ e o saldo de pontos desce no mesmo quadro. |

**Planta**

| Estado | Comportamento |
|---|---|
| Normal | Estações selecionáveis; destino válido destacado (contorno + ícone, não só cor). |
| Posição inválida | Aviso escrito ("posição inválida"); "Confirmar posição" desabilitado. |

**Confirmação de ponto** (também usada por "Encerrar incompleto")
- Modal com o texto do que acontece (fecha o dia) e dois botões, Voltar e Confirmar. Esc ou Voltar fecham sem mudar nada. Tocar fora do modal não confirma nem fecha.

**Carregamento e erro:** não há carregamento (dados locais e em memória) nem erro de sistema; toda falha do jogador é uma recusa escrita (P7). Falha de telemetria é silenciosa e nunca bloqueia a tela.

---

## Interaction Map

Convenção: "Toque / Mouse" é toque ou clique, ambos no `pointerdown` (P2). O 2º toque "Confirmar?" (5 s) só vale para evento de toque; mouse e teclado agem direto.

**Desktop**

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Ícone de app | Abre o app | W/S, setas, Enter | Abre o app em tela cheia | Realce no mesmo quadro; troca instantânea |
| Bater ponto | Abre a Confirmação | Enter com foco | Modal | n/a |
| Pedir empréstimo | Pede (50) | Enter com foco | Soma 50 à verba; recalcula o painel | Verba muda; a luz pode apagar |
| Encerrar incompleto | Abre a Confirmação | Enter com foco | Modal | n/a |
| Voltar | Volta ao pátio | Esc | Fecha o terminal | n/a |

**Apps (comum)**

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Voltar (40×40) | Volta ao Desktop | Esc | Fecha o app, estado preservado | n/a |
| Aba | Troca a aba | A/D ou ←/→ | Troca o conteúdo | Aba ativa com contorno e texto em negrito |
| Linha da lista | Seleciona e mostra o detalhe | W/S ou ↑/↓ | Atualiza o detalhe fixo | Linha realçada |
| ▲ / ▼ | Página anterior/próxima | PgUp/PgDn | Pagina | n/a |

**Shopping**

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Comprar | Toque: 1º toque vira "Confirmar?" por 5 s, 2º compra. Mouse: compra direto | Enter compra direto | Soma ao estoque e desconta a verba | Item pisca; recusa: treme + motivo |

**Relatório:** só abas e paginação, sem ações.

**E-mails**

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Linha de e-mail | Abre a leitura e marca como lido | Enter | Tela cheia de leitura | O marcador some |
| Voltar à lista | Volta à lista | Esc (na leitura volta à lista; na lista, ao Desktop) | n/a | n/a |
| Resposta pronta | Toque: 2 toques. Mouse: direto | 1, 2, 3 | Registra a resposta | A resposta aparece no texto; os botões somem |

**Manutenção de Bancadas**

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Melhorar | Toque: 2 toques. Mouse: direto | Enter | Sobe um nível e gasta pontos | ✓ no nível; saldo desce |

**Planta**

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Estação | Toque: tocar a estação e depois o destino. Mouse: arrastar e soltar (ou os dois toques) | Setas movem a estação selecionada | Move a estação | Destino válido/inválido destacado |
| Confirmar posição | Aplica | Enter | Grava a nova posição | A planta "assenta" na grade |
| Cancelar | Desfaz | Esc | Volta à posição anterior | n/a |

**Confirmação de ponto**

| Componente | Toque / Mouse | Teclado | Efeito |
|---|---|---|---|
| Confirmar | Fecha o dia | Enter | Vai ao Balanço |
| Voltar | Volta ao Desktop | Esc | Nada muda |

**Ordem de foco (Tab e W/S):** Desktop: ícones (esquerda para direita, cima para baixo), depois Bater ponto, Pedir empréstimo, Encerrar incompleto. Apps: Voltar, abas, lista, botão de ação. E-mails em leitura: Voltar à lista, depois as respostas de cima para baixo. Planta: Voltar, estações (ordem da grade), Confirmar posição, Cancelar. Confirmação: foco inicial em Confirmar; Tab alterna com Voltar.

---

## Data Requirements

| Dado | Dono | Terminal faz | App |
|---|---|---|---|
| Verba, rodada atual, luz de verba inconclusiva | Expediente | lê | todos (barra de estado) |
| Dia, cota de produção, pedidos de empréstimo restantes | Expediente | lê | Desktop, Relatório |
| Chamar bater ponto, empréstimo, encerrar incompleto | Expediente | escreve (chama; o Expediente valida) | Desktop |
| Catálogo (nome, custo, efeito) e abas liberadas | Estoque / Estações | lê | Shopping |
| Estoque por item | Estoque | lê e escreve (a compra soma ao estoque) | Shopping |
| Registro de cada rodada (onda, V/D, abates, retorno) | Arena | lê | Relatório |
| Dossiê dos inimigos | Inimigos | lê | Relatório (aba Onda) |
| Resultado e advertência por dia | Expediente | lê | Relatório (aba Dias) |
| E-mails (remetente, assunto, texto, lido, respostas prontas, resposta dada) | Narrativa / Índice-RH | lê e escreve (lido, resposta) | E-mails |
| Estações liberadas, níveis, pontos de melhoria, custos | Estações | lê e escreve (nível, pontos) | Manutenção |
| Posições das estações e regra de posição válida | Estações | lê e escreve (posição) | Planta |
| Pontos do índice de eficiência | Índice-RH | **nunca lê** (só a chave de desenvolvimento, no Relatório e na HUD) | n/a |

Regra: a tela nunca guarda cópia de dado de outro sistema; lê na hora de abrir. Todo valor (custos, limites, tempos) vem do `config.js`, nunca fixo na tela.

**Atualização:** cada tela lê os dados ao abrir e de novo a cada evento que os muda (compra, empréstimo, melhoria, e-mail lido), nunca por polling; a barra de estado atualiza no mesmo quadro.
**Nulo:** número ausente mostra "—"; estoque 0 mostra "nenhum"; caixa sem e-mails mostra "Nenhuma mensagem"; Relatório sem rodadas mostra "nenhuma rodada ainda"; dossiê sem dados mostra só o nome da onda.

---

## Events Fired

Telemetria da demo (snake_case, passado). Sem dado pessoal.

| Evento | Quando | Dados |
|---|---|---|
| `terminal_opened` | abre o Desktop | dia, rodada, tipo de entrada (toque, mouse, teclado) |
| `terminal_app_opened` | abre um app | app |
| `item_purchased` | compra aceita | item, custo, verba depois |
| `purchase_refused` | compra recusada | item, motivo |
| `loan_requested` | empréstimo | dia, pedidos usados |
| `workday_end_confirmed` | confirma bater ponto ou encerrar incompleto | tipo, dia, verba |
| `email_read` | abre e-mail | id, remetente |
| `email_replied` | resposta registrada | id, resposta |
| `station_upgraded` | melhoria aceita | estação, nível novo, pontos depois |
| `station_moved` | posição confirmada | estação |

Nenhum evento dispara efeito de jogo. A lista final de telemetria é do spike e do `analytics-engineer`.

**Sem evento** (navegação ou só leitura): Voltar, trocar de aba, selecionar linha, paginar, abrir e cancelar a Confirmação.

---

## Transitions & Animations

Valores provisórios, ajustáveis no `config.js`.

| Momento | Efeito | Duração |
|---|---|---|
| Abrir/fechar terminal, trocar app ou aba | Troca instantânea, sem animação de janela | 0 |
| Toque ou clique em controle | Realce no mesmo quadro | 1 quadro |
| Compra aceita | Item pisca; estoque e verba mudam no mesmo quadro | ~150 ms |
| Compra recusada | Botão treme e o motivo aparece | ~200 ms |
| Melhoria aceita | ✓ aparece no nível | 1 quadro |
| Planta confirmada | A estação "assenta" na grade | ~100 ms |
| Luz de verba, marcador de e-mail | Pulso lento | ~1 Hz |
| Dia 6+ com verba inconclusiva | Terminal fecha sozinho | 1,5 s até o Balanço |
| Modal de Confirmação | Aparece instantâneo | 0 |

Com `prefers-reduced-motion`: sem tremer nem pulsar (destaque fixo); o piscar vira troca de cor com texto. Nada impede o jogador de agir durante uma animação.

---

## Input Method Completeness Checklist

| Verificação | Estado | Nota |
|---|---|---|
| Toda ação alcançável só por toque (sem teclado, sem hover) | Sim | Voltar, abas, listas, ▲/▼, respostas e Planta têm alvo de 40×40 |
| Toda ação alcançável só por mouse | Sim | Mesmos alvos; sem arrastar obrigatório (Planta tem dois toques) |
| Toda ação alcançável só por teclado | Sim | W/S, setas, A/D, Enter, Esc, 1 a 3 (E-mails), PgUp/PgDn |
| Nenhuma informação só em hover | Sim | O detalhe fica no painel fixo (P6) |
| Nenhum gesto exclusivo de toque (pinça, duplo toque, segurar) | Sim | `touch-action: none`; só toque simples e o arrastar da Planta (com alternativa) |
| Confirmação contra toque errado | Sim | Compra, melhoria e resposta pedem "Confirmar?" só em toque; Bater ponto e Encerrar pedem modal em qualquer entrada |
| Foco visível para teclado | Sim | Contorno de 2 px no item em foco, além do realce |
| Controle por gamepad | Não | Fora do escopo da demo (`Gamepad Support: None` na configuração) |
| Funciona em retrato | Não | Pausa com o aviso "gire o celular" (P4) |

---

## Accessibility

Não existe `design/accessibility-requirements.md`. Esta seção registra só o que o terminal garante; o nível do projeto fica para `/ux-design accessibility`.

- **Texto:** 12 px lógicos para texto de decisão (preços, motivos, e-mails, botões) e 8 px só para rótulos curtos (P3). Contraste mínimo 4,5:1, com as cores definidas pela art bible.
- **Cor nunca é o único sinal:** luz de verba (texto "inconclusiva"), e-mail não lido (negrito + "●"), destino válido na Planta (contorno + ícone), eficácia no dossiê (ícone + texto), nível comprado (✓).
- **Alvos:** 40×40 lógicos no mínimo, com 4 px entre eles.
- **Movimento:** nada obrigatório depende de animação; `prefers-reduced-motion` desliga tremor e pulso.
- **Motivos escritos** em todo botão desabilitado (P7), sem exigir hover.
- **Sem limite de tempo** no terminal (só o fechamento automático do Dia 6+, que é narrativo e aparece no Balanço).
- **Não coberto:** leitor de tela (canvas) e remapeamento de teclas. Limitação conhecida até o nível de acessibilidade ser decidido.

---

## Localization Considerations

- Idioma da demo: pt-BR. Textos em arquivo de strings (chave → texto), nunca dentro da tela.
- Cada motivo de botão desabilitado tem chave própria ("faltam rodadas", "falta verba", "a última rodada já passou", "escolha um item", "nível máximo", "sem pontos", "posição inválida").
- Limites de caracteres: tabela do P3, já com 40% de margem para tradução; o que passar trunca com "…" e o texto inteiro aparece no detalhe.
- E-mails e dossiê quebram linha sozinhos; o e-mail cabe em ~11 linhas de 12 px e pagina com ▲/▼ se passar.
- Números sem separador de milhar (valores pequenos); moeda e ícones não mudam por idioma.
- Outro idioma só troca o arquivo de strings; os e-mails são conteúdo da Narrativa e entram na lista de tradução dela.

---

## Acceptance Criteria

1. **GIVEN** o pátio sem luta nem estação aberta, **WHEN** o jogador toca ou clica no Terminal (ou aperta E/Enter perto dele), **THEN** o Desktop abre, o tempo do dia não corre por causa disso e um clique em outra estação é ignorado.
2. **GIVEN** uma luta ou uma estação aberta, **WHEN** o jogador tenta abrir o terminal, **THEN** nada acontece.
3. **GIVEN** qualquer app aberto, **WHEN** o jogador toca Voltar ou aperta Esc, **THEN** volta ao Desktop com o estado preservado; Esc no Desktop volta ao pátio.
4. **GIVEN** uma tela de 844×390 em paisagem, **WHEN** qualquer tela do terminal é aberta, **THEN** nenhum controle fica cortado e todo alvo tem pelo menos 40×40 lógicos.
5. **GIVEN** o Shopping com verba menor que o custo, **WHEN** o jogador tenta comprar, **THEN** nada é descontado, o botão treme e aparece "falta verba".
6. **GIVEN** verba igual ao custo, **WHEN** o jogador compra, **THEN** a compra é aceita e a verba chega a 0.
7. **GIVEN** a última rodada concluída, **WHEN** o jogador abre o Shopping, **THEN** os itens aparecem e "Comprar" fica desabilitado com "a última rodada já passou".
8. **GIVEN** um toque no botão Comprar, **WHEN** o evento é de toque, **THEN** o 1º toque muda o botão para "Confirmar?" por 5 s e só o 2º compra; com mouse, o 1º clique compra.
9. **GIVEN** o Dia 1 sem Armamento liberado, **WHEN** o Shopping abre, **THEN** só as abas Peças e Runas aparecem; Equip. surge no Dia 2, Ingred. no Dia 3 e Material no Dia 4.
10. **GIVEN** verba inconclusiva no Dia 2, **WHEN** o jogador usa Pedir empréstimo uma vez, **THEN** o segundo pedido fica desabilitado com "sem pedidos neste dia"; no Dia 1 os pedidos são ilimitados e nos Dias 4 e 5 não há.
11. **GIVEN** verba inconclusiva nos Dias 2 a 5, **WHEN** o jogador toca Encerrar incompleto, **THEN** aparece o modal e só Confirmar fecha o dia.
12. **GIVEN** o Dia 6+ e a verba que fica inconclusiva com o terminal aberto, **WHEN** a verba muda, **THEN** o terminal fecha e o Balanço "Demissão recomendada" aparece em 1,5 s.
13. **GIVEN** e-mails não lidos, **WHEN** o jogador bate ponto, **THEN** o dia fecha e os e-mails seguem não lidos no dia seguinte.
14. **GIVEN** um e-mail com respostas prontas, **WHEN** o jogador responde, **THEN** a resposta fica registrada e verba, estoque, índice e arena não mudam.
15. **GIVEN** a Planta com posição inválida, **WHEN** o jogador tenta confirmar, **THEN** "Confirmar posição" fica desabilitado com "posição inválida" e a estação continua onde estava.
16. **GIVEN** o Relatório, **WHEN** qualquer aba é aberta, **THEN** nenhum ponto do índice de eficiência aparece (a menos que a chave de desenvolvimento esteja ligada).
17. **GIVEN** um celular em retrato, **WHEN** o terminal está aberto, **THEN** aparece "gire o celular", o jogo pausa e, ao girar de volta, o terminal reaparece no mesmo estado.
18. **GIVEN** `prefers-reduced-motion`, **WHEN** a compra é recusada ou a luz de verba pulsa, **THEN** não há tremor nem pulso, só texto e destaque fixo.
19. **GIVEN** um teclado sem mouse, **WHEN** o jogador percorre Desktop, Shopping, E-mails e Manutenção, **THEN** consegue abrir, selecionar, comprar, responder, melhorar e voltar sem tocar o mouse.
20. **GIVEN** qualquer tela do terminal, **WHEN** o jogador toca um controle, **THEN** a resposta visual aparece em até 1 quadro e a nova tela completa em até 100 ms (meta; medida no spike).
21. **GIVEN** uma tela de 844×340 (barra do navegador visível), **WHEN** qualquer tela do terminal abre, **THEN** nenhum controle fica cortado e todo alvo mede pelo menos 40 lógicos (≈ 37 CSS px; a meta de 44 CSS px vale a partir de 390 px de altura).
22. **GIVEN** um teclado, **WHEN** o jogador percorre cada tela com Tab ou W/S, **THEN** o foco segue a ordem definida no Interaction Map e nunca fica preso nem sai da tela.

**Evidência (UI, BLOCKING):** um screenshot retido em `production/qa/evidence/` por tela tocada (Desktop, Shopping, Relatório, E-mails lista e leitura, Manutenção, Planta, Confirmação), em paisagem, mais um de retrato com o aviso.

---

## Open Questions

| # | Pergunta | Dono | Resolver até |
|---|---|---|---|
| 1 | Esc dentro do e-mail aberto volta à lista (e só o 2º Esc fecha o app): é o certo, ou deve ir direto ao Desktop como nos outros apps? | UX | Antes de implementar E-mails |
| 2 | Compra e melhoria com mouse sem limite de repetição: precisa de trava anti-clique-duplo (ex.: ignorar o 2º clique em 150 ms)? | UX + dev | Spike |
| 3 | As dimensões do pátio vêm de `estacoes.md`: confirmar que as células saem com pelo menos 24 px. A Planta nunca fica bloqueada (o terminal só abre fora da luta); a linha "só leitura quando bloqueada" do `terminal.md` UI Requirements deve ser corrigida no GDD | Estações | Antes de implementar a Planta |
| 4 | Quantas linhas de lista cabem em ~340 px de altura visível (5 no Shopping, 6 nos outros) | UX | Spike em aparelho |
| 5 | Gesto e aviso de som antes do primeiro toque (também em `interaction-patterns.md`) | UX | Spike |
| 6 | Limite de 1 e-mail do colega por dia, respostas prontas e mudança de tom (GDD terminal OQ 1 e 2) | Diretor do jogo + narrativa | Antes dos e-mails |
| 7 | O dossiê aparece só no Relatório ou também no Shopping? (GDD terminal OQ 3) | Diretor do jogo | Antes do Relatório |
| 8 | Quantos dias de histórico o Relatório guarda? (GDD terminal OQ 4) | Diretor do jogo | Antes do Relatório |
| 9 | Nível de acessibilidade do projeto e leitor de tela em canvas (`/ux-design accessibility`) | UX | Pré-produção |
| 10 | Telemetria do terminal: lista final de eventos e consentimento LGPD | Analytics + brief | Spike |
| 11 | O Depósito (vista somente leitura do estoque, regra 5 do `terminal.md`) não tem tela nesta spec: vira aba "Estoque" no Shopping ou app próprio? | Diretor do jogo + UX | Antes de implementar o Shopping |
