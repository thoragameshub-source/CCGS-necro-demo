# UX Spec: Arena (Aguardando, Em luta, Resolvida)

> **Status**: In Review
> **Author**: user + ux-designer
> **Last Updated**: 2026-12-05
> **Journey Phase(s)**: Luta: soltar a criatura, assistir e lançar poções, coletar o resultado
> **Platform Target**: Web (desktop e celular em paisagem); toque e mouse iguais, teclado como atalho
> **Template**: UX Spec

---

## Purpose & Player Need

A Arena é onde a criatura luta sozinha e o jogador vê se a montagem funcionou. O jogador só age lançando poções (Alquimia) e controlando o ritmo.

- **Necessidade:** ler a luta (quem bate em quem, quanto, quanta Vida resta) e decidir em tempo real o momento da poção, sem perder o fio por causa da interface.
- **Falha da tela:** o jogador não entende por que perdeu, lança poção sem querer, ou toca Pular por engano e perde a luta que queria controlar.

---

## Player Context on Arrival

- Chega depois de montar a criatura (Junção → Ressurreição → Armamento) e de ver a onda no dossiê. Pode ter poções no estoque (a partir do Dia 3).
- Sem criatura pronta, a Arena só mostra a onda.
- Estado típico: expectativa; é o momento de pagar o planejamento.

---

## Navigation Position

- Pátio → Arena (ponto fixo do pátio). Consome toda a entrada: o terminal e as estações não abrem.
- Estados em sequência: Aguardando → Em luta (Pausada é variante) → Resolvida → Aguardando (próxima onda, sem criatura) ou Pátio.
- Profundidade: 1 nível; nada abre por cima da luta.

---

## Entry & Exit Points

| Entrada | Origem | Dado levado |
|---|---|---|
| Toque ou clique na Arena (o goblin chega) | Pátio | criatura em espera (ou nenhuma), onda do dia e da rodada, poções em estoque |

| Saída | Destino | Condição |
|---|---|---|
| Voltar (40×40) ou Esc | Pátio | só em Aguardando; a criatura continua em espera |
| Coletar | Aguardando (sem criatura pronta); na 5ª rodada, Pátio com "Cota cumprida" | só em Resolvida; a criatura é consumida (vitória ou derrota) e registro, retorno e pontos entram |

---

## Layout Specification

### ASCII Wireframe

```text
AGUARDANDO
│ ◄ Verba 120 · Rodada 2/5                                       │ 40
│ ┌ criatura ────────────────┐ ┌ onda (3 inimigos) ─────────────┐│
│ │ Remendado · Runa Fogo    │ │ Caçador     V 30 F 4 R 1  ⚔    ││
│ │ Vida 90 Força 8 Resist 2 │ │   fraqueza: fogo ▲ eficaz      ││
│ │ Habilidade: turno 1 8    │ │ Caçador     ...                ││
│ │ [prévia da criatura]     │ │ Piromante   ...   ▼ fraco      ││
│ └──────────────────────────┘ └────────────────────────────────┘│
│ sem criatura pronta   (motivo P7, se for o caso)               │
│ [Soltar a criatura]                                            │ 40

EM LUTA
│ Verba 120 · Rodada 2/5 · turno 4              (sem Voltar)     │ 40
│                                       ┌ Caçador   ▓▓▓▓░ 20/30 ┐│
│   (criatura)  ▓▓▓▓▓░ 58/90            │ Caçador   ▓▓▓▓▓ 30/30 ││
│   figura à esquerda                   │ Piromante ▓▓▓▓▓ 25/25 ││
│                  figuras e números flutuantes, arena redonda   ││
│ Criatura golpeia Caçador: ▲ 12     (log da última ação)       │
│ [❚❚][1x][2x][4x]   [Pular]                    [Tônico][Ferro]  │ 40

RESOLVIDA
│ Verba 120 · Rodada 2/5                        (sem Voltar)     │
│              VITÓRIA  ✓            (texto + ícone)             │
│  Abates: 3/3     Retorno: +65     Ponto de melhoria: +1        │
│  Drops: Osso ×2 · Couro ×1                                     │
│  Blueprint: Lâmina Afiada          (só na vitória da 5ª rodada)│
│  Coach: "Fala do coach em até 2 linhas de 60 caracteres."      │ (só se o coach fala)
│ [Coletar]                                                      │
```

### Layout Zones

- **Barra de estado (40 px):** Voltar (só em Aguardando), verba, rodada e, em luta, o número do turno. Em luta e em Resolvida não há Voltar (a Arena consome a entrada).
- **Aguardando:** à esquerda o cartão da criatura (tipo, runa, status, habilidade, prévia); à direita os 3 cartões da onda no formato do dossiê (nome, Vida, Força, Resistência, ícone do ataque, marcas de fraqueza e resistência) com a eficácia da criatura contra cada um (ícone + texto "eficaz / normal / fraco"). Texto de decisão em 12 px; rótulos em 8 px.
- **Em luta:** a arena ocupa o conteúdo (280 px): a criatura à esquerda e os inimigos empilhados à direita, cada um com a barra de Vida e o valor numérico sempre visíveis. O log da última ação é uma linha de 12 px logo acima da faixa inferior.
- **Faixa inferior (40 px, P10):** à esquerda Pausa, 1x, 2x e 4x (40×40, 4 px entre eles); Pular separado por 8 px ou mais; à direita os botões de poção (40×40, com ícone, quantidade e atalho no desktop).
- **Resolvida:** vitória ou derrota com ícone e texto, abates, retorno, ponto, drops por matéria-prima e, na vitória da 5ª rodada, a linha de blueprint; Coletar na barra de ações.
- **Legenda do Rádio Coach (Resolvida):** quando o coach fala a vitória ou a derrota, uma linha "Coach:" em 12 px, de até 2 linhas de 60 caracteres, logo acima da barra de ações. É texto fixo (não toast): fica até o Coletar, sem depender de som nem de tempo. Se o coach não fala, a linha não existe e o espaço não é reservado. A abertura do dia e as outras falas ficam na HUD do pátio (`hud.md`).
- **Números flutuantes** (regra de UI): dourado = dano, verde = eficaz, cinza = fraco, vermelho = revide, sempre com prefixo de texto: **▲** eficaz, **▼** fraco, **−** revide, sem prefixo no dano normal. 12 px, sobem por 0,9 s. "Congelado" e "+25" (Sombra) aparecem como texto.
- **Decisões de layout:** o Voltar some em luta e em Resolvida; o log de uma linha em 12 px substitui o histórico; os 3 inimigos ficam empilhados para as barras caberem em 12 px; Pular fica separado dos controles de velocidade (P10).

### Component Inventory

| Componente | Padrão | Onde |
|---|---|---|
| Cartão da criatura | P8 | Aguardando |
| Cartão de inimigo (dossiê) com eficácia | P8, P3 | Aguardando; versão compacta em luta |
| Barra de Vida + valor numérico | P14 | Em luta |
| Faixa de controles (Pausa, velocidade, Pular, poções) | P10 | Em luta |
| Botão de poção (ícone, quantidade, atalho) | P10, P7 | Em luta |
| Botão de ação grande | P5, P7 | Aguardando (Soltar), Resolvida (Coletar) |
| Tela de resultado | P15 | Resolvida |

### Information Hierarchy

1. Vida da criatura e dos inimigos (barras e números), sempre visíveis.
2. O último golpe (número flutuante e log).
3. Os botões de poção (quando há estoque) e a velocidade.
4. Em Aguardando, a eficácia da criatura contra cada inimigo; em Resolvida, o resultado e o retorno.

---

## States & Variants

**Aguardando**

| Estado | Comportamento |
|---|---|
| Com criatura pronta | Cartões da criatura e da onda, com a eficácia; "Soltar a criatura" habilitado. |
| Sem criatura pronta | Mostra a onda; "Soltar" desabilitado: "sem criatura pronta". Voltar sai. |
| Criatura com equipamento ou runa | O cartão mostra o status final e a habilidade da runa (quem decide é a Criatura). |

**Em luta**

| Estado | Comportamento |
|---|---|
| Velocidade | 1x, 2x ou 4x; o botão ativo fica com contorno e texto em negrito (não só cor). Trocar nunca reinicia o turno em andamento. |
| Pausada | O tempo para, inclusive números flutuantes e brilhos. O botão Pausa vira "Retomar" (ícone + texto). Pular continua disponível. Poções ficam desabilitadas com o motivo "pausada". |
| Efeito de poção ativo | Ícone da poção + turnos restantes junto à barra da criatura, em 12 px *(proposta de UX; o GDD não define)*. |
| Revide em Gelo | No turno múltiplo de 3 aparece o texto "congelado" (azul + texto) no lugar do número de revide. |
| Cura da Sombra | "+25" em roxo, com o prefixo "+". |

**Botões de poção (Em luta)**

| Estado | Comportamento |
|---|---|
| Poção em estoque, lançamento disponível | Habilitado; mostra ícone, quantidade e atalho (1 a 3, no desktop). |
| Lançamento feito e limite atingido (1 por luta; 2 no N2) | Desabilitado: "limite de lançamentos". |
| Luta pausada | Desabilitado: "pausada". |
| Sem estoque da poção | O botão não aparece. |
| Sem nenhuma poção | A área de poções fica vazia (também antes do Dia 3). |
| Lançada | O efeito entra no início do próximo turno; o botão mostra "lançada" até lá e o log registra o lançamento. |
| Duplo toque na mesma poção | O 2º só conta se o limite permitir (N2) e houver outra unidade; senão é recusado com "limite de lançamentos". |

**Pular**

| Estado | Comportamento |
|---|---|
| Em toque | O 1º toque vira "Confirmar?" por 5 s; o 2º resolve o resto da luta sem lançar poção. |
| Com mouse ou teclado | Resolve direto. |
| Depois de Pular | As poções que sobraram ficam no estoque. |

**Resolvida**

| Estado | Comportamento |
|---|---|
| Vitória | Ícone ✓ e texto "VITÓRIA"; abates, retorno, +1 ponto de melhoria e drops por matéria-prima; na 5ª rodada, a linha de blueprint. |
| Derrota | Ícone ✗ e texto "DERROTA"; retorno parcial dos abates, sem ponto; drops dos abates feitos (valem na derrota); sem blueprint. |
| Pausa e velocidade | Não aparecem. |
| Legenda do coach | Se o coach fala a vitória ou a derrota, a linha "Coach:" aparece com o resultado e fica até o Coletar. Sem fala, não aparece. |
| Coletar | Consome a criatura, grava o registro e gera a próxima onda. O 2º toque seguido é ignorado. |
| 5ª rodada (5/5) coletada | Volta ao pátio com "Cota cumprida". |

**Orientação e aba (P4)**
- Em retrato ou com a aba em segundo plano, a luta entra em **Pausada** automaticamente. Ao voltar, continua pausada e o jogador toca Retomar (a luta não anda sem ele). O minigame das estações, que não tem pausa, **reinicia** ao voltar *(decisão proposta)*.

**Carregamento e erro:** não há carregamento (dados locais e em memória) nem erro de sistema; toda falha do jogador é uma recusa escrita (P7). Falha de telemetria é silenciosa e nunca bloqueia a tela.

---

## Interaction Map

Convenção: "Toque / Mouse" no `pointerdown` (P2). O 2º toque "Confirmar?" (5 s) só vale em toque e só para **Pular**. Soltar a criatura e Coletar agem no 1º toque.

**Aguardando**

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Voltar (40×40) | Volta ao pátio | Esc | Sai; a criatura continua em espera | n/a |
| Soltar a criatura | Inicia a luta | Enter | Estado Em luta | O botão some e a faixa de controles aparece |

**Em luta**

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Pausa / Retomar | Alterna a pausa | Espaço | Para ou retoma o tempo | O ícone e o texto trocam no mesmo quadro |
| 1x, 2x, 4x | Define a velocidade | ← desacelera, → acelera (1x ↔ 2x ↔ 4x) | Muda o ritmo sem reiniciar o turno | O botão ativo fica com contorno e negrito |
| Pular | Toque: 2 toques. Mouse: direto | Enter com foco | Resolve o resto da luta sem lançar | Vai direto a Resolvida |
| Botão de poção | 1 toque lança | 1, 2, 3 | A poção entra no início do próximo turno (passo 0) | O botão mostra "lançada"; o log registra o lançamento |

**Resolvida**

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Coletar | Consome a criatura e coleta | Enter | Registro, retorno, ponto, drops e nova onda | Vai a Aguardando ou ao pátio (5ª rodada) |

**Para o GDD:** o `arena.md` define 1, 2 e 3 como velocidade; esta spec move a velocidade para ←/→ e deixa 1 a 3 para as poções (`alquimia.md`). Falta ajustar o `arena.md`.

**Ordem de foco (Tab e W/S):** Aguardando: Voltar, Soltar a criatura. Em luta: Pausa, 1x, 2x, 4x, Pular, poções (esquerda para direita). Resolvida: Coletar.

---

## Data Requirements

| Dado | Dono | Arena faz | Onde |
|---|---|---|---|
| Verba, rodada e dia | Expediente | lê | barra de estado |
| Criatura (status finais, tipo, runa, habilidade, passivas, equipamento) | Criatura | lê; consome ao coletar | Aguardando, Em luta |
| Onda (3 inimigos: nome, Vida, Força, Resistência, tipo de ataque, fraqueza) | Inimigos | lê; gera a próxima onda ao coletar | Aguardando, Em luta |
| Eficácia por tipo | Inimigos | lê | Aguardando, golpes |
| Poções em estoque, limite de lançamentos, efeitos | Alquimia | lê e escreve (lança; o estoque baixa) | Em luta |
| Estado da luta (turno, Vida atual, `rng` semeado, lançamentos por turno) | Arena | lê e escreve | Em luta |
| Retorno, abates, drops, blueprint | Arena / Forja | escreve (soma ao estoque e à verba) | Resolvida |
| Ponto de melhoria e índice | Estações / Índice-RH | escreve (+1 ponto na vitória; índice interno) | Resolvida |
| Registro da rodada | Arena | escreve (lido pelo Relatório) | Resolvida |
| Nível da Alquimia | Estações | lê | poções |

Regra: a luta é determinística (`rng` semeado + lançamentos por turno). Os pontos do índice nunca são exibidos (só na chave de desenvolvimento). Valores (tempo do turno 0,6 s, durações dos efeitos) vêm do `config.js`.

**Atualização:** Vida, turno, efeitos e log atualizam a cada turno, no mesmo quadro do golpe; poções e estoque só ao lançar; o resultado uma vez, ao resolver.
**Nulo:** sem criatura mostra "sem criatura pronta"; sem poções a área fica vazia; sem blueprint a linha não aparece; sem inimigos vivos a barra mostra 0.

---

## Events Fired

Telemetria da demo (snake_case, passado). Sem dado pessoal.

| Evento | Quando | Dados |
|---|---|---|
| `battle_started` | Soltar a criatura | dia, rodada, runa, tipo, eficácia contra a onda |
| `potion_thrown` | poção lançada | poção, turno, luta pausada ou não |
| `battle_speed_changed` | muda a velocidade | de, para |
| `battle_paused` | pausa ou retoma | pausada, turno |
| `battle_skipped` | Pular confirmado | turno, poções restantes |
| `battle_resolved` | a luta termina | resultado, abates, retorno, turnos |
| `battle_collected` | Coletar | dia, rodada, ponto ganho |

Nenhum evento dispara efeito de jogo. A lista final é do spike e do `analytics-engineer`.

**Sem evento:** Voltar e o aparecimento do resultado (coberto por `battle_resolved`).

---

## Transitions & Animations

Valores provisórios, ajustáveis no `config.js`.

| Momento | Efeito | Duração |
|---|---|---|
| Aguardando → Em luta | Troca instantânea; a faixa de controles aparece | 0 |
| Turno | Um turno de golpes e revides | 0,6 s a 1x (0,3 s a 2x; 0,15 s a 4x) |
| Golpe | Brilho no alvo e número flutuante no mesmo quadro | brilho 0,15 s; número sobe por 0,9 s |
| Pausa e velocidade | Respondem no mesmo quadro, sem animação | 0 |
| Poção lançada | O botão mostra "lançada" até o próximo turno | até 1 turno |
| Abate | O inimigo cai e a barra zera | ~300 ms |
| Fim da luta | A tela de resultado aparece logo após o último golpe e espera o jogador | 0 |
| Coletar | Troca instantânea | 0 |
| Retrato ou aba em segundo plano | Pausa automática | 0 |

Com `prefers-reduced-motion`: sem brilho nem tremor; os números flutuantes aparecem fixos por 0,9 s com o prefixo (▲, ▼, −); o log de uma linha continua. Nada obrigatório depende de animação.

---

## Input Method Completeness Checklist

| Verificação | Estado | Nota |
|---|---|---|
| Toda ação alcançável só por toque | Sim | Voltar, Soltar, Pausa, 1x/2x/4x, Pular, poções e Coletar têm alvo ≥ 40×40 |
| Toda ação alcançável só por mouse | Sim | Mesmos alvos |
| Toda ação alcançável só por teclado | Sim | Enter, Esc, Espaço, ←/→, 1 a 3 |
| Nenhuma informação só em hover | Sim | Eficácia e status ficam visíveis em Aguardando |
| Nenhum gesto exclusivo de toque | Sim | Só toque simples; `touch-action: none` |
| Confirmação contra toque errado | Parcial | Só Pular pede "Confirmar?" em toque; poção, pausa e velocidade agem no 1º toque (a luta é em tempo real) |
| Foco visível para teclado | Sim | Contorno de 2 px |
| Gamepad | Não | Fora do escopo da demo (`Gamepad Support: None` na configuração) |
| Funciona em retrato | Não | Pausa automática com o aviso "gire o celular" (P4) |

---

## Accessibility

Sem `design/accessibility-requirements.md`; esta seção registra só o que a Arena garante.

- **Texto:** números de dano, log e valores de Vida em 12 px lógicos; rótulos em 8 px (P3). Contraste mínimo 4,5:1 (cores da art bible, ainda inexistente).
- **Cor nunca é o único sinal:** os números têm prefixo (▲ eficaz, ▼ fraco, − revide, + cura); vitória e derrota têm ícone e texto; a velocidade ativa tem contorno e negrito; a eficácia tem ícone e texto.
- **Alvos:** 40×40 lógicos no mínimo, com 4 px entre eles; Pular separado por 8 px ou mais.
- **Tempo:** a luta é em tempo real, mas o jogador pode pausar a qualquer momento (poções ficam desabilitadas na pausa), reduzir o ritmo (1x) ou Pular. A luta é determinística, então o resultado depende só do turno em que a poção entra, não de reflexo preciso: uma poção lançada em qualquer momento do turno entra no início do próximo.
- **Movimento:** `prefers-reduced-motion` desliga brilho e tremor; os números ficam fixos.
- **Motivos escritos** nos botões desabilitados (P7): "pausada", "limite de lançamentos", "sem criatura pronta".
- **Legenda do coach:** a fala de vitória ou derrota tem texto fixo na Resolvida, até o Coletar (regra do nível Basic em `design/accessibility-requirements.md`).
- **Não coberto:** leitor de tela e remapeamento de teclas. Limitação conhecida até o nível de acessibilidade do projeto ser decidido. Pergunta registrada: velocidade abaixo de 1x como opção de acessibilidade.

---

## Localization Considerations

- Idioma da demo: pt-BR, textos em arquivo de strings (chave → texto), nunca dentro da tela.
- Chaves próprias: "sem criatura pronta", "limite de lançamentos", "pausada", "lançada", "Confirmar?", "VITÓRIA", "DERROTA", "Cota cumprida", "congelado", "Coach:".
- Nomes de inimigos, runas, poções, matérias-primas e blueprints vêm do catálogo, não da tela.
- O log "Criatura golpeia Caçador: ▲ 12" é uma string com parâmetros (ator, alvo, prefixo, valor), para a ordem das palavras mudar em outro idioma.
- Limites de caracteres: tabela do P3, já com 40% de margem para tradução; o que passar trunca com "…" e o texto inteiro aparece no detalhe. O log tem o limite de 60 caracteres (P3).
- Números sem separador; os prefixos ▲, ▼, − e + não mudam por idioma.
- Outro idioma só troca o arquivo de strings.

---

## Acceptance Criteria

1. **GIVEN** uma criatura pronta, **WHEN** o jogador toca Soltar a criatura, **THEN** a luta começa, o botão some e a faixa de controles aparece.
2. **GIVEN** nenhuma criatura pronta, **WHEN** a Arena abre, **THEN** mostra a onda e "Soltar" fica desabilitado com "sem criatura pronta".
3. **GIVEN** Aguardando, **WHEN** o jogador toca Voltar ou aperta Esc, **THEN** volta ao pátio e a criatura continua em espera; em luta e em Resolvida não há Voltar.
4. **GIVEN** a onda em Aguardando, **WHEN** a tela abre, **THEN** cada inimigo mostra Vida, Força, Resistência, tipo de ataque e a eficácia da criatura (ícone + texto).
5. **GIVEN** uma luta em andamento, **WHEN** o jogador toca Pausa ou aperta Espaço, **THEN** o tempo para (inclusive números e brilhos) no mesmo quadro e o botão vira "Retomar".
6. **GIVEN** uma luta, **WHEN** o jogador troca a velocidade (1x, 2x, 4x ou ←/→), **THEN** muda o ritmo sem reiniciar o turno em andamento e o resultado é o mesmo da velocidade 1x.
7. **GIVEN** uma luta com poção em estoque, **WHEN** o jogador toca a poção ou aperta 1 a 3, **THEN** o efeito entra no início do próximo turno, o botão mostra "lançada" e o log registra o lançamento.
8. **GIVEN** o limite de lançamentos atingido (1; 2 no N2), **WHEN** o jogador toca outra poção, **THEN** é recusada com "limite de lançamentos".
9. **GIVEN** a luta pausada, **WHEN** o jogador toca uma poção, **THEN** o botão está desabilitado com "pausada" e nada é lançado.
10. **GIVEN** uma poção sem estoque, **WHEN** a faixa de controles é desenhada, **THEN** o botão dela não aparece; antes do Dia 3 não há botão de poção.
11. **GIVEN** um toque em Pular, **WHEN** o evento é de toque, **THEN** o 1º toque vira "Confirmar?" por 5 s e só o 2º resolve a luta; com mouse ou teclado resolve direto, e as poções ficam no estoque.
12. **GIVEN** a luta resolvida em vitória, **WHEN** a tela de resultado abre, **THEN** mostra ícone ✓ e "VITÓRIA", abates, retorno, +1 ponto, drops por matéria-prima e, na 5ª rodada, a linha de blueprint.
13. **GIVEN** a luta resolvida em derrota, **WHEN** a tela de resultado abre, **THEN** mostra ícone ✗ e "DERROTA", retorno parcial, sem ponto e sem blueprint, com os drops dos abates feitos.
14. **GIVEN** a tela de resultado, **WHEN** o jogador toca Coletar duas vezes seguidas, **THEN** a criatura é consumida e coletada uma vez só.
15. **GIVEN** a 5ª rodada coletada, **WHEN** o jogador confirma, **THEN** volta ao pátio com "Cota cumprida".
16. **GIVEN** um golpe, **WHEN** o número flutuante aparece, **THEN** tem o prefixo de texto correspondente (▲, ▼, −) além da cor.
17. **GIVEN** um celular em retrato ou a aba em segundo plano, **WHEN** a luta está em andamento, **THEN** ela pausa automaticamente e, ao voltar, continua pausada até o jogador tocar Retomar.
18. **GIVEN** uma tela de 844×390 em paisagem, **WHEN** qualquer estado da Arena aparece, **THEN** nenhum controle fica cortado e todo alvo tem pelo menos 40×40 lógicos.
19. **GIVEN** um teclado sem mouse, **WHEN** o jogador percorre Aguardando, Em luta e Resolvida, **THEN** consegue soltar, pausar, mudar a velocidade, lançar poções, pular e coletar sem tocar o mouse.
20. **GIVEN** `prefers-reduced-motion`, **WHEN** há golpes, **THEN** não há brilho nem tremor, só os números fixos com o prefixo.
21. **GIVEN** qualquer tela da Arena, **WHEN** o jogador toca um controle, **THEN** a resposta visual aparece em até 1 quadro e a nova tela completa em até 100 ms (meta; medida no spike).
22. **GIVEN** uma tela de 844×340 (barra do navegador visível), **WHEN** qualquer estado da Arena abre, **THEN** nenhum controle fica cortado e todo alvo mede pelo menos 40 lógicos (≈ 37 CSS px; a meta de 44 CSS px vale a partir de 390 px de altura).
23. **GIVEN** um teclado, **WHEN** o jogador percorre cada tela com Tab ou W/S, **THEN** o foco segue a ordem definida no Interaction Map e nunca fica preso nem sai da tela.
24. **GIVEN** a Resolvida em que o coach fala a vitória ou a derrota, **WHEN** a tela abre, **THEN** a linha "Coach:" aparece em texto de 12 px, com no máximo 2 linhas de 60 caracteres, e permanece até o Coletar, com o som ligado ou desligado; sem fala, a linha não aparece.

**Evidência (UI, BLOCKING):** um screenshot retido em `production/qa/evidence/` por estado (Aguardando, Em luta com poções, Pausada, Resolvida em vitória e em derrota), em paisagem, mais um de retrato com o aviso.

---

## Open Questions

| # | Pergunta | Dono | Resolver até |
|---|---|---|---|
| 1 | Atalhos: a velocidade passou para ←/→ e as poções ficam com 1 a 3; ajustar `arena.md` (regra 4 e UI Requirements) | Design | Antes de implementar |
| 2 | Coletar leva a Aguardando "sem criatura pronta"; deveria ir direto ao pátio? | UX | Antes de implementar |
| 3 | O efeito de poção ativo (ícone + turnos restantes junto à barra da criatura) é proposta de UX: incluir no GDD? | Design | Antes de implementar |
| 4 | Velocidade abaixo de 1x (0,5x) como opção de acessibilidade para o jogador que precisa de mais tempo | UX + Design | Pré-produção |
| 5 | O minigame reinicia ao voltar do retrato e a luta continua pausada: confirmar as duas regras | UX | Spike |
| 6 | Mais de 3 poções distintas em estoque ao mesmo tempo (limite de botões na faixa) | Design | Se houver mais receitas |
| 7 | Nível de acessibilidade do projeto, em especial luta em tempo real e prefixos nos números (`/ux-design accessibility`) | UX | Pré-produção |
| 8 | Telemetria da Arena: lista final e consentimento LGPD | Analytics + brief | Spike |
