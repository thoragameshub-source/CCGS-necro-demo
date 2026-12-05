# Interaction Pattern Library

> **Status**: In Design
> **Author**: user + ux-designer
> **Last Updated**: 2026-12-05
> **Template**: Interaction Pattern Library

---

## Overview

Demo web de Necromancia Corporativa, jogável no navegador do celular em paisagem. Toque e mouse são entradas iguais; o teclado é só atalho no desktop e nenhuma ação depende dele. Base lógica 640×360, grade de 24 px. Os valores em CSS px assumem uma tela de ~844×390 (escala ~1,08×) e são metas não medidas em aparelho; o spike (`production/spikes/web-export-spike-plan.md`) confirma. Achados que motivam estes padrões: `prototypes/web-export-spike/RESULTS.md`.

---

## Pattern Catalog

| ID | Padrão | Categoria | Usado em |
|---|---|---|---|
| P1 | Escala fracionária com tarjas | Layout | todas as telas |
| P2 | Alvo de toque | Input | todo controle |
| P3 | Texto legível | Data Display | todas as telas |
| P4 | Orientação e navegador | Overlay | jogo inteiro |
| P5 | Moldura de tela | Layout | todas as telas |
| P6 | Lista selecionável + ação | Input | Shopping, Armamento, Junção, Ressurreição, Alquimia, Manutenção, E-mails |
| P7 | Botão desabilitado com motivo | Feedback | todo botão de ação |
| P8 | Encaixe e pré-visualização | Input | Junção, Ressurreição, Armamento |
| P9 | Minigame de toque único | Input | Junção, Ressurreição |
| P10 | Controles da Arena | Input | Arena |
| P11 | Arrastar e soltar | Input | Planta |
| P12 | Abas | Navigation | Shopping, Relatório |
| P13 | Modal de confirmação | Overlay | Confirmação de ponto |
| P14 | Barra de Vida | Data Display | Arena |
| P15 | Resultado de luta | Data Display | Arena |
| P16 | Toggle | Input | Tela inicial (Som, Enviar dados de uso) |

---

## Patterns

### P1. Escala fracionária com tarjas

**Category**: Layout
**Used In**: todas as telas

**Description**: O canvas 640×360 é escalado sem cortar nada; a sobra vira tarja preta.

**Specification**:
- Escala = min(larguraVisível/640, alturaVisível/360), proporção 16:9 mantida.
- Altura visível por `100dvh`, recalculada em `resize` e `orientationchange`.
- Filtro nearest, sem suavização. Em celular a escala fica abaixo de 2×, então os pixels saem levemente irregulares (aceito).
- Desktop e tablet usam a mesma regra.

**When to Use**: sempre.
**When NOT to Use**: nunca recortar conteúdo para caber.

---

### P2. Alvo de toque

**Category**: Input
**Used In**: todo controle interativo

**Description**: Toda ação tem área sensível mínima de 40×40 lógicos (~44 CSS px); o desenho pode ser menor.

**Specification**:
- Área sensível mínima 40×40 lógicos, expandida em volta do desenho (ex.: botão de 24 px).
- Espaçamento mínimo de 4 px lógicos entre áreas; sem sobreposição.
- Ação no `pointerdown`; realce imediato (1 quadro) e som de clique.
- **Exceção, ações que o navegador só permite depois de um gesto** (liberar o áudio, tela cheia, abrir aba nova): em toque agem no `pointerup` (ou `click`), porque o `pointerdown` de toque não conta como gesto de ativação; com mouse e teclado agem direto. A confirmar em aparelho no spike.
- CSS `touch-action: none` e `user-select: none` no canvas: sem zoom por duplo toque nem rolagem da página.
- Sem hover: dicas e descrições aparecem em toque curto (selecionar) ou em painel fixo.
- Ação destrutiva ou cara (comprar, descartar): só quando o evento é de toque (`pointerType == "touch"`), segundo toque no mesmo botão, que vira "Confirmar?" por 5 s. Com mouse ou teclado a ação é direta (decisão do terminal: o jogo não pode ser lento no desktop).
- Teclado (W/S, setas, Enter, E, Esc) continua como atalho no desktop; cada atalho tem botão equivalente.
- Ordem de foco (Tab e W/S): Voltar, depois o conteúdo (cima para baixo, esquerda para direita), depois os botões da barra de ações. O foco inicial vai ao primeiro item selecionável do conteúdo; cada spec lista a sequência exata.

**When to Use**: todo controle.
**When NOT to Use**: n/a.

---

### P3. Texto legível

**Category**: Data Display
**Used In**: todas as telas

**Description**: Dois tamanhos de texto, pelo papel na decisão do jogador.

**Specification**:
- 12 px lógicos (~13 CSS px): texto de decisão (preços, resultados, botões de poção, e-mails).
- 8 px lógicos (~9 CSS px): só rótulos curtos, legendas e flavor que não bloqueiam decisão.
- Contraste mínimo 4,5:1 sobre o fundo; cores definidas pela art bible (ainda inexistente).
- A spec de cada tela lista qual texto é "de decisão".
- Limites de caracteres, já com 40% de margem para tradução (capacidade ÷ 1,4). As larguras assumem uma fonte pixel com avanço de 7 px em 12 px e 5 px em 8 px (a confirmar na art bible):

| Elemento | Largura útil | Capacidade | Limite pt-BR |
|---|---|---|---|
| Botão de ação | 208 px | 29 | 20 |
| Aba | 124 px | 17 | 12 |
| Linha de lista (nome) | 220 px | 31 | 22 |
| Linha de motivo, log da Arena | 624 px | 89 | 60 |
| Linha de painel de detalhe | 264 px | 37 | 26 |
| Resposta pronta de e-mail (2 linhas) | 2 × 600 px | 170 | 120 |
| Rótulo de 8 px | 80 px | 16 | 11 |

**When to Use**: toda tela.
**When NOT to Use**: n/a.

---

### P4. Orientação e navegador

**Category**: Overlay
**Used In**: jogo inteiro

**Description**: Em retrato o jogo pausa e pede para girar o celular; sem fullscreen forçado.

**Specification**:
- Retrato: tela cheia "Gire o celular"; o tempo da Arena e dos minigames para.
- Ao voltar para paisagem retoma de onde parou, sem perder estado.
- Sem fullscreen forçado nem trava de orientação.
- Botão opcional "Tela cheia", visível só onde `requestFullscreen` existe (Android Chrome); no iPhone Safari não aparece.
- A barra do navegador pode reduzir a altura visível: P1 se adapta; cada spec de tela confirma que seus controles não ficam cortados a 340 px de altura. A 340 px a escala é ~0,94× e o alvo de 40 lógicos mede ~38 CSS px (abaixo dos 44 da meta, que vale a partir de ~390 px de altura).
- Aba em segundo plano: pausa e retoma ao voltar.

**When to Use**: sempre ativo.
**When NOT to Use**: n/a.

### P5. Moldura de tela

**Category**: Layout
**Used In**: todas as telas

**Description**: Três faixas fixas em todas as telas.

**Specification**:
- Barra de estado em cima (40 px, para caber o Voltar de 40×40 sem invadir o conteúdo): saldo, rodada, luz de verba, botão Voltar (substitui Esc).
- Conteúdo no meio (280 px).
- Barra de ações embaixo (40 px).
- A barra de estado aparece em todo app do terminal (`terminal.md`).
- **Variante sem Voltar** (Balanço e Resultados, `balanco-resultados.md`): título e dia no lugar de saldo, rodada e luz de verba, sem botão Voltar, porque o dia já fechou.
- Margem de 8 px; nada importante nos 8 px das bordas.

**When to Use**: toda tela.
**When NOT to Use**: Arena em luta usa a faixa inferior do P10.

---

### P6. Lista selecionável + ação

**Category**: Input / Data Display
**Used In**: Shopping, Armamento, Junção, Ressurreição, Alquimia, Manutenção, E-mails

**Description**: Lista de linhas, painel de detalhe fixo e botão de ação na barra de ações.

**Specification**:
- Linhas de 40 px com 4 px de espaço, 5 a 6 por tela (5 com abas ou linha de motivo). Excesso usa paginação com botões ▲/▼ de 40×40; sem rolagem por arrastar.
- Um toque seleciona e mostra o detalhe no painel fixo (equivalente do hover, proibido pelo P2).
- Comprar, equipar e fabricar usam a confirmação de 2 toques do P2.
- Teclado: W/S ou setas movem a seleção; Enter aciona o botão.

**When to Use**: escolher um item entre vários.
**When NOT to Use**: escolha entre 2 a 3 opções fixas (usar botões diretos).

---

### P7. Botão desabilitado com motivo

**Category**: Feedback
**Used In**: todo botão de ação

**Description**: Botão desabilitado continua tocável e diz por quê.

**Specification**:
- Linha fixa acima da barra de ações com o motivo escrito (ex.: "falta runa").
- Cor não é o único sinal: o rótulo muda e o ícone ganha cadeado.
- Cobre as recusas do Armamento e a receita sem ingrediente da Alquimia.

**When to Use**: sempre que uma ação estiver indisponível.
**When NOT to Use**: poção sem estoque na Arena (o botão some; ver P10).

---

### P8. Encaixe e pré-visualização

**Category**: Input
**Used In**: Junção, Ressurreição, Armamento

**Description**: Montar a criatura em encaixes tocáveis com resultado visível.

**Specification**:
- Encaixes são alvos de 40×40 (5 peças na Junção; runa; equipamento).
- Tocar o encaixe abre a lista de estoque (P6) filtrada para ele; tocar um item preenche; tocar o encaixe cheio esvazia.
- Pré-visualização da criatura e soma de Vida, Força e Resistência sempre visíveis, atualizadas no mesmo quadro do toque.
- Eficácia contra a onda por inimigo: ícone + texto "eficaz / normal / fraco", nunca só cor.

**When to Use**: telas de montagem.
**When NOT to Use**: n/a.

---

### P9. Minigame de toque único

**Category**: Input
**Used In**: Junção, Ressurreição

**Description**: Barra curta com marcador e zona; um toque decide.

**Specification**:
- Até 3 s. A área de toque é a tela inteira acima da barra de ações, não só a zona.
- Só o primeiro toque conta. Resposta "normal / bom / ótimo" no mesmo quadro, com texto.
- Botão Pular de 40×40 sempre visível. Pular ou errar dá "normal", sem perda de material.
- Espaço e Enter também acionam no desktop.

**When to Use**: apenas nas estações com minigame.
**When NOT to Use**: Armamento, Alquimia e Forja não têm minigame.

---

### P10. Controles da Arena

**Category**: Input
**Used In**: Arena

**Description**: Faixa inferior de 40 px durante a luta, com velocidade e poções.

**Specification**:
- Pausa, 1x, 2x, 4x (4 × 40 px + espaços de 4 px) à esquerda; Pular separado deles por pelo menos 8 px; poções à direita.
- Pular é irreversível (resolve a luta sem lançar poção): em toque pede o 2º toque "Confirmar?" (P2); com mouse e teclado age direto. Poção, pausa e velocidade agem no 1º toque.
- Poção: botão de 40×40 por poção em estoque (ícone, quantidade, atalho 1/2/3 no desktop). Sem estoque, o botão some.
- Usar poção é um toque só, sem confirmação (acontece durante a luta). O botão desabilita no turno em que não pode ser usado, com o motivo pelo P7.
- Aguardando: "Soltar a criatura" na barra de ações. Resolvida: "Coletar" no lugar do Enter.
- Esc sai só em Aguardando; em celular o Voltar do P5 faz o mesmo.

**When to Use**: Arena.
**When NOT to Use**: n/a.

---

### P11. Arrastar e soltar

**Category**: Input
**Used In**: Planta

**Description**: Único gesto de arrastar do jogo, com alternativa por dois toques.

**Specification**:
- Alternativa sem arrastar: tocar o objeto, depois tocar o destino; destino válido destacado com ícone + contorno, não só cor.
- Posição inválida: aviso escrito (P7). Planta bloqueada: só leitura, sem alvos.
- Células da grade de pelo menos 24 px.

**When to Use**: Planta.
**When NOT to Use**: qualquer outra tela (usar P6 ou P8).

---

### P12. Abas

**Category**: Navigation
**Used In**: Shopping, Relatório

**Description**: Barra de abas para trocar entre grupos de conteúdo da mesma tela.

**Specification**:
- Barra de 40 px no topo do conteúdo, larguras iguais, no máximo 5 abas; rótulo de até 12 caracteres (P3).
- Aba ativa com contorno e negrito (não só cor). Troca instantânea.
- Teclado: A/D ou ←/→. Aba não liberada não aparece.

**When to Use**: 2 a 5 grupos paralelos de conteúdo.
**When NOT to Use**: 6 ou mais grupos, ou hierarquia (usar lista, P6).

---

### P13. Modal de confirmação

**Category**: Overlay
**Used In**: Confirmação de ponto (Bater ponto, Encerrar incompleto)

**Description**: Caixa sobre a tela, para ações que fecham o dia.

**Specification**:
- Escurece o fundo; texto de até 2 linhas em 12 px dizendo o que acontece.
- Dois botões de 40 px: Voltar (esquerda) e Confirmar (direita), separados por 8 px ou mais.
- Esc é Voltar; Enter confirma (como no GDD); foco inicial em Confirmar. Tocar fora do modal não faz nada.

- **Variante informativa** (política de privacidade, detalhes de e-mail): só texto e um botão Fechar de 40 px; Esc ou Enter fecham; tocar fora não faz nada; o fundo fica como estava.

**When to Use**: ação irreversível que fecha o dia; a variante informativa, para texto que o jogador só lê.
**When NOT to Use**: ações comuns (usar o 2º toque do P2).

---

### P14. Barra de Vida

**Category**: Data Display
**Used In**: Arena

**Description**: Barra de Vida da criatura e de cada inimigo, sempre visível em luta.

**Specification**:
- Barra e valor "atual/máx" em 12 px; o valor numérico garante que a cor não seja o único sinal.
- A barra encolhe no mesmo quadro do golpe. Em 0, a barra esvazia e a figura cai.

**When to Use**: toda unidade em luta.
**When NOT to Use**: n/a.

---

### P15. Resultado de luta

**Category**: Data Display
**Used In**: Arena (estado Resolvida)

**Description**: Tela de resumo ao fim da luta.

**Specification**:
- Ícone e texto "VITÓRIA" ou "DERROTA"; linhas de abates, retorno, ponto de melhoria, drops e, na 5ª rodada vencida, blueprint.
- Botão grande Coletar na barra de ações; espera o jogador (nada confirma sozinho); o 2º toque seguido é ignorado.

**When to Use**: fim de toda luta.
**When NOT to Use**: n/a.

---

### P16. Toggle

**Category**: Input
**Used In**: Tela inicial (Som, Enviar dados de uso)

**Description**: Liga ou desliga uma opção; o estado atual é sempre legível sem depender de cor.

**Specification**:
- Área sensível de pelo menos 40×40 lógicos, cobrindo o ícone ou a caixa e o texto.
- Estado em ícone ou marca **e** texto ("Som: ligado", "Enviar dados de uso: ligado"); a cor não é o único sinal.
- Alterna no `pointerdown`, na hora; sem confirmação. A troca de ícone e texto acontece no mesmo quadro.
- Teclado: Espaço ou Enter com foco; um atalho de uma tecla é opcional (M para som).
- O estado persiste na sessão (em memória); cada spec diz se a escolha persiste além disso.

**When to Use**: opção binária que vale até ser trocada.
**When NOT to Use**: ação com efeito imediato e irreversível (usar botão de ação, P2) ou escolha entre 3 ou mais valores (usar lista, P6, ou abas, P12).

---

## Animation Standards

Valores provisórios, ajustáveis no `config.js`; os da tabela vêm das specs.

| Evento | Duração | Regra |
|---|---|---|
| Troca de tela ou aba | 0 | Instantânea, sem animação de janela |
| Realce de toque ou clique | 1 quadro | No mesmo quadro do `pointerdown` |
| Recusa (tremor + texto) | ~200 ms | O texto do motivo é o sinal; o tremor é extra |
| Compra aceita (item pisca) | ~150 ms | Estoque e verba mudam no mesmo quadro |
| Encaixe de peça | 1 quadro | A peça "trava" e a criatura se redesenha |
| Planta confirmada ("assenta") | ~100 ms | n/a |
| "Confirmar?" (2º toque) | 5 s | O botão volta ao normal sozinho |
| Pulso (luz de verba, e-mail novo) | ~1 Hz | Fixo com movimento reduzido |
| Brilho de golpe / número flutuante | 0,15 s / 0,9 s | Os números têm prefixo (▲ ▼ − +) |
| Abate | ~300 ms | n/a |
| Resultado do minigame (texto) | ~600 ms | n/a |
| Turno da Arena | 0,6 s (1x), 0,3 s (2x), 0,15 s (4x) | n/a |

Regras gerais: nenhuma animação bloqueia a entrada; nada obrigatório depende de animação; com `prefers-reduced-motion` desligam tremor, brilho e pulso (o destaque fica fixo e o texto permanece).

---

## Sound Standards

Nenhum arquivo de áudio está definido; o áudio é a definir com o `audio-director`. Estas são as regras do padrão:

| Categoria | Quando | Regra |
|---|---|---|
| Clique de UI | todo toque ou clique em controle | Toca no mesmo quadro do realce |
| Confirmação | compra, equipar, fabricar, montar, reanimar | Tom curto e agudo |
| Recusa | ação recusada | Tom grave; o texto do motivo continua sendo o sinal |
| E-mail novo | chega mensagem | Aviso curto |
| Encaixe | peça no encaixe | Estalo curto |
| Golpe, abate, vitória, derrota | Arena | Um som por tipo de golpe; abate, vitória e derrota distintos |
| Rádio Coach | fim da luta | Voz; opcional |

Regras gerais: nenhum som antes do primeiro toque (restrição do navegador; a tela inicial do gap 1 cuida disso); o mudo (gap 3) fica sempre alcançável e persiste na sessão; **som nunca é o único sinal** de nada (texto e ícone sempre acompanham); no máximo 8 sons simultâneos *(provisório)*; sem música obrigatória na demo.

---

## Gaps & Patterns Needed

**Controles padrão do checklist:**

| Controle | Estado na demo |
|---|---|
| Botão (ação, voltar, desabilitado) | Usado: P2, P5, P7 |
| Lista | Usado: P6 |
| Grade | Usado: Planta (P11) |
| Modal e diálogo | Usado: P13 |
| Barra de abas | Usado: P12 |
| Barra de progresso | Gap: a barra de Vida existe (P14); falta a de carregamento (gap 9) |
| Toast (aviso curto) | Gap 4 |
| Toggle | Usado: P16 |
| Dropdown, slider, campo de texto | Não usados: sem opções numéricas nem texto livre; o formulário de feedback é externo |
| Tooltip | Não usado: sem hover (P2) |
| Rolagem por arrastar | Não usada: a lista pagina com ▲/▼ (P6), para não brigar com o toque |

**Padrões que faltam:**

| # | Gap | Quem precisa | Prioridade |
|---|---|---|---|
| 1 | ~~Tela inicial: toque para começar, aviso de privacidade/LGPD e tela cheia~~ Resolvido: `design/ux/tela-inicial.md` | Demo web (P4, pergunta do som) | Resolvido |
| 2 | ~~Botão "Pré-wishlist" e fluxo do formulário externo~~ Resolvido: `design/ux/pre-wishlist.md` | Brief (meta comercial) | Resolvido |
| 3 | Mudo sempre alcançável nas telas de jogo (o padrão P16 existe; falta posicioná-lo na HUD e no pátio) | Regra de polimento dos protótipos | Média (`/ux-design hud`) |
| 4 | Toast/recado (recado da Empresa, "Cota cumprida", comunicado do RH) | HUD, terminal, Arena | Média |
| 5 | Balanço de fim de dia | Terminal (existe no protótipo, sem spec) | Média |
| 6 | HUD do pátio (verba, placar, metas) | Terminal, Arena | Média (`/ux-design hud`) |
| 7 | Depósito / vista do estoque | Terminal OQ 11 | Média |
| 8 | Cartão de inimigo (dossiê) como padrão próprio: hoje vive dentro de P8 e se repete em 3 telas | Relatório, Arena, Ressurreição | Baixa |
| 9 | Barra de carregamento do boot web | Spike | Baixa |

---

## Open Questions

- Quantas linhas de lista cabem em ~340 px de altura visível (P5/P6): o spike confirma em aparelho.
- Regra de pausa por orientação quando o minigame (P9) está rodando: reinicia ou retoma de onde parou?
- Alvo mínimo de 40 lógicos mede ~38 CSS px a 340 px de altura (abaixo dos 44 recomendados): subir o mínimo para 44 lógicos? O spike mede.
- Som: só toca depois do primeiro toque; o gesto de "iniciar" e o aviso de som viram o gap 1 (tela inicial).
