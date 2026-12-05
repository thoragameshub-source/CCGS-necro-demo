# Resultados do spike de export Web

PROTOTYPE - NOT FOR PRODUCTION

Limites e método: `production/spikes/web-export-spike-plan.md`. Nada foi medido ainda; cada célula vazia significa "não testado".

## Baseline estático do protótipo HTML/JS (2026-12-05)

Medido nos arquivos, sem navegador: tempo de carga e FPS reais **não** foram medidos.

| Item | Valor |
|---|---|
| `index.html` | 92 490 B (30 023 B com gzip -9) |
| `config.js` | 8 420 B (3 107 B com gzip -9) |
| Assets e vendor | nenhum arquivo (só `provenance.yaml`); sem requisições externas |
| Total do jogo | cerca de 101 KB brutos, cerca de 33 KB com gzip |

Achados de leitura do código (não testados em aparelho):

- **Entrada:** usa `pointerdown`, que funciona com toque. Não há `touch-action` no CSS, então o navegador do celular pode aplicar zoom por duplo toque e rolagem.
- **Escala:** `fit()` usa `s = max(1, floor(min(innerWidth/640, innerHeight/360)))` com `PIXEL = true`. Em celular em paisagem a altura visível costuma ser menor que 360 px, e o canvas de 360 px ficaria cortado embaixo (`overflow: hidden`). Com escala 1× numa tela de 844×390 o jogo ocupa só 640×360. Precisa de escala não inteira ou de outra base.
- **Alvos de toque:** a grade de 24 px sai com 22 a 26 px CSS num celular em paisagem, abaixo da faixa de 44 a 48 px que as diretrizes de plataforma costumam recomendar para toque. Texto de 8 px lógicos sai com 7 a 9 px CSS.
- **Teclado:** os menus ainda dependem de W/S, setas, Enter, E e Esc; no celular não há teclado, então toda tela precisa de botões tocáveis.

## Build medido

| Item | Valor |
|---|---|
| Versão do Godot e dos templates | |
| Variante de escala (A inteira, B não inteira) | |
| Threads (sim/não) | |
| Otimizações de tamanho usadas | |
| Tamanho total do build | |
| Tamanho transferido (comprimido) | |
| Maior arquivo | |

## Por aparelho

| Aparelho | Navegador | Rede | Tempo até jogar | FPS | Toque acerta | Texto 8 px legível | Som após 1º toque | Pré-wishlist abre | Barra do navegador em paisagem | Aba em segundo plano |
|---|---|---|---|---|---|---|---|---|---|---|
| Baseline (protótipo HTML/JS) | Chrome desktop | | | | | | | | | |
| Desktop | Chrome | | | | | | | | | |
| Desktop | Firefox | | | | | | | | | |
| Desktop | Safari | | | | | | | | | |
| iPhone | Safari | | | | | | | | | |
| Android | Chrome | | | | | | | | | |

## Hospedagem

| Host | Limite por arquivo | Compressão | Cabeçalhos | Observações |
|---|---|---|---|---|
| (host estático escolhido) | | | | |
| itch.io (rascunho) | | | | |

## Decisão

- Resultado: (passa / no limite / falha)
- Motivo:
- Próximo passo:
