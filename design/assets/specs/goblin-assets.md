# Asset Specs — Character: Goblin (personagem principal)

> **Source**: Art-ref/referencias/main-char (sprites definidos; não há perfil em design/narrative/)
> **Art Bible**: design/art/art-bible.md (Seções 1–4; a Seção 8, padrões de asset, ainda não existe — dimensões e formato derivam dos sprites reais e são propostas)
> **Generated**: 2026-12-05
> **Status**: 4 assets specced / 0 approved / 0 in production / 0 done (arte existente, a formalizar)
> **Revisão**: modo solo — art-director e technical-artist pulados; restrições técnicas não validadas.

## Bloco compartilhado

- **Tela:** 48×48 px por quadro, PNG RGBA, fundo transparente, sem anti-aliasing. Corpo com 42–44 px de altura (topo em y≈2, pés em y≈45–46), cerca de 2 células da grade de 24 px.
- **Paleta fixa (13 cores, `pal13`), nenhum asset novo acrescenta cor:**
  - contorno: #282825
  - pele, da sombra ao brilho: #48833A, #6DB93E, #87D546, #A0E360, #CAFF89
  - couro do avental e botas: #714F3F, #4F3130
  - interior da orelha e couro claro: #8A665D, #B28E89
  - calça: #48474C
  - olhos e crachá em branco: #F2F0F8, #B0B2DF
  - (papéis das cores inferidos por inspeção dos pixels)
- **Traços fixos:** pele verde, orelhas grandes com ponta pálida e interior marrom-rosado, avental de couro marrom grande demais, calça escura, botas marrons, crachá em branco na alça. Forma mais "mole e curvada" da cena (§3).
- **Sem acento:** nenhum ciano, âmbar, laranja ou vermelho no goblin (§1 P1). O verde é cor de personagem, exceção proposta ao 60-30-10, ainda não registrada na §4.
- **Contorno oficial:** #282825 (o dos sprites; o `paletas.json` P1 define #0A0C11, não adotado).
- **Importação no Godot:** filtro Nearest, sem mipmaps, compressão lossless, escala em números inteiros.
- **Nomes (`snake_case`):** `goblin_<estado>_<direção>.png`.

## ASSET-001 — Goblin parado, 4 direções

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | 4 arquivos de 48×48 px |
| Format | PNG RGBA |
| Naming | `goblin_idle_south.png`, `goblin_idle_north.png`, `goblin_idle_east.png`, `goblin_idle_west.png` |
| Source files | `pl_south_pal13.png`, `pl_north_pal13.png`, `pl_east_pal13.png`, `pl_west_pal13.png` |

**Visual Description:**
Pose de repouso de um goblin verde, ombros caídos, com avental de couro grande demais e botas pesadas. Leste e oeste são desenhos separados (o oeste não é o espelho do leste; 526 pixels diferem) e ambos ficam como estão.

**Art Bible Anchors:**
- §1 P2: silhueta legível em cinza chapado.
- §1 P3: pátio sujo e feito à mão, crachá em branco.
- §3: silhueta mais mole que o resto da cena.

**Generation Prompt (apenas para variações; os originais não se refazem):**
"pixel art, 48x48, top-down 3/4 view goblin worker, green skin, big pointed ears, oversized brown leather apron, dark trousers, brown boots, small white badge on strap, single 1px dark outline #282825, 13-color palette, no anti-aliasing, flat transparent background". Negative: "smooth gradients, glow, red, orange, cyan, extra colors, 3D render, blurred edges, emoji style".

**Status:** Needed (arte existente, a formalizar)

## ASSET-002 — Goblin caminhando de frente (sul)

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | folha 192×48 px, 4 quadros de 48×48 |
| Format | PNG RGBA |
| Naming | `goblin_walk_south.png` |
| Source file | `walk_frente_4q_pal13.png` |

**Visual Description:**
Ciclo de 4 quadros com balanço do avental e dos braços, passo alternado. A silhueta se mantém legível em cada pose-chave; a animação carrega mais do apelo que o detalhe estático.

**Art Bible Anchors:**
- §1 P2: silhueta legível, movimento rico.
- §3: silhueta mole e curvada.

**Generation Prompt:** o do ASSET-001 + "walk cycle, 4 frames, front view, alternating steps, apron sway". Mesmo negative.

**Status:** Needed (arte existente, a formalizar)

## ASSET-003 — Goblin caminhando de costas (norte)

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | folha 192×48 px, 4 quadros de 48×48 |
| Format | PNG RGBA |
| Naming | `goblin_walk_north.png` |
| Source file | `walk_costas_4q_pal13.png` |

**Visual Description:**
Mesmo ciclo visto de costas, com ombros e orelhas mais largos na silhueta, fiéis aos 4 quadros existentes.

**Art Bible Anchors:** §1 P2, §3.

**Generation Prompt:** o do ASSET-001 + "walk cycle, 4 frames, back view". Mesmo negative.

**Status:** Needed (arte existente, a formalizar)

## ASSET-004 — Goblin caminhando de lado

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | folha 192×48 px, 4 quadros de 48×48 |
| Format | PNG RGBA |
| Naming | `goblin_walk_west.png` (olha para a esquerda) |
| Source file | `walk_lado_4q_pal13.png` |

**Visual Description:**
Perfil em 4 quadros, olhando para a esquerda. **Leste = espelho horizontal desta folha** (decisão de mario em 2026-12-05): `goblin_walk_east.png` é gerado espelhando a de oeste, sem desenho novo. Aceito que o crachá e o avental fiquem trocados em relação ao `goblin_idle_east`.

**Art Bible Anchors:** §1 P2, §3.

**Generation Prompt:** o do ASSET-001 + "walk cycle, 4 frames, side view facing left". Mesmo negative.

**Status:** Needed (arte existente, a formalizar); `goblin_walk_east.png` por espelho da de oeste.

## Pendências

1. Verde do goblin e contorno #282825 estão fora da §4 da art bible; registrar lá.
2. ~~Leste e oeste~~ resolvido em 2026-12-05: caminhada de leste é o espelho da de oeste.
3. §8 (padrões de asset) da art bible não escrita; dimensões e formato aqui são propostas.
