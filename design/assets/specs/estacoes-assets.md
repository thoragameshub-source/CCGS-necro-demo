# Asset Specs — System: Estações e Pátio

> **Source**: design/gdd/estacoes.md (Core Rules 1–9; Visual/Audio Requirements); terminal.md; arena.md; design/game-brief.md; referências em Art-ref/referencias (R04, R05, R06, R20)
> **Art Bible**: design/art/art-bible.md (Seções 1–4; a Seção 8 ainda não existe, então dimensões e quadros são propostas)
> **Generated**: 2026-12-05
> **Status**: 11 assets specced / 0 approved / 0 in production / 0 done
> **Revisão**: modo solo, art-director e technical-artist pulados; restrições técnicas não validadas.

## Bloco compartilhado

- **Formato:** PNG RGBA, fundo transparente, sem anti-aliasing, filtro Nearest, sem mipmaps, escala em números inteiros. Nomes em `snake_case`.
- **Grade:** 24 px. A pegada de cada estação é em células; a tela do sprite é a pegada mais 24 px de altura. Medidas propostas: o tamanho do pátio ainda não está definido.
- **Contorno:** 1 px #282825, o mesmo dos personagens.
- **Forma (§3):** estações e objetos da Empresa são retângulos e grades, ângulos retos, cantos alinhados, sem círculo liso. O desgaste fica no desenho, não na forma. Cada estação tem uma silhueta vertical própria.
- **Luz (§1 e §2):** estação ociosa fica apagada; ativa ganha âmbar #FBBF24 e animação de movimento. Luz rúnica é ciano (#38BDF8, #4FD1C5), nunca vermelho. Sem verde (exclusivo do goblin).
- **Níveis:** uma base por estação mais 3 overlays (N1 a N3) na mesma tela, só com as peças e a luz rúnica acrescentadas.
- **Marca da Empresa:** o diamante sem letras aparece em caixas, caixotes e carimbos.
- **Prompt base:** "pixel art, top-down 3/4 view, dark industrial necromancy workstation, iron and stone, stamped with a blank diamond emblem, single 1px outline #282825, limited palette, no anti-aliasing, transparent background". **Negative:** "smooth gradients, saturated green, red decoration, 3D render, blurred edges, emoji style".

## Estações (ASSET-022 a 026)

Cada uma gera: `station_<nome>_base.png`, `station_<nome>_idle.png` (2 quadros), `station_<nome>_active.png` (4 quadros) e `station_<nome>_lvl1.png` a `_lvl3.png`.

### ASSET-022 — Junção

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | pegada 3×2, tela 72×72 px |
| Format | PNG RGBA |
| Naming | `station_juncao_base.png`, `_idle`, `_active`, `_lvl1`..`_lvl3` |

**Visual Description:** mesa larga e baixa com ganchos e fios de costura. Ativa: as peças se encaixam, âmbar nos ganchos. N1 a N3: mais ganchos e uma segunda prateleira de sobressalente.
**Art Bible Anchors:** §1 (luz só no que importa), §2 (estação ociosa apagada), §3 (silhueta vertical própria). **Generation Prompt:** prompt base + "wide low workbench with hooks and sewing thread". **Status:** Needed

### ASSET-023 — Ressurreição

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | pegada 3×3, tela 72×96 px |
| Format | PNG RGBA |
| Naming | `station_ressurreicao_base.png`, `_idle`, `_active`, `_lvl1`..`_lvl3` |

**Visual Description:** mesa quadrada com anel de runas no chão, desenhado à mão. Ociosa: runas apagadas. Ativa: runas ciano acesas em sequência. N1 a N3 acrescentam mais anéis de luz rúnica.
**Art Bible Anchors:** §1 P1 (ciano = runa), §2, §3. **Generation Prompt:** prompt base + "table with a ring of cyan runes on the floor". **Status:** Needed

### ASSET-024 — Armamento

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | pegada 2×2, tela 48×72 px |
| Format | PNG RGBA |
| Naming | `station_armamento_base.png`, `_idle`, `_active`, `_lvl1`..`_lvl3` |

**Visual Description:** rack vertical de armas com suportes. Ativa: a peça encaixa na haste, brilho âmbar curto. N1 a N3: segundo encaixe e mais ganchos.
**Art Bible Anchors:** §1 P1, §2, §3. **Generation Prompt:** prompt base + "vertical weapon rack with brackets". **Status:** Needed

### ASSET-025 — Alquimia

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | pegada 2×2, tela 48×72 px |
| Format | PNG RGBA |
| Naming | `station_alquimia_base.png`, `_idle`, `_active`, `_lvl1`..`_lvl3` |

**Visual Description:** bancada com frascos e tubos; líquidos em ciano ou teal, nunca verde ou vermelho. Ativa: bolhas e brilho ciano. N1 a N3: mais frascos e tubos.
**Art Bible Anchors:** §1 P1, §2, §3, §4. **Generation Prompt:** prompt base + "alchemy bench with flasks and tubes, cyan liquid". **Status:** Needed

### ASSET-026 — Forja

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | pegada 3×2, tela 72×72 px |
| Format | PNG RGBA |
| Naming | `station_forja_base.png`, `_idle`, `_active`, `_lvl1`..`_lvl3` |

**Visual Description:** fornalha de ferro com chaminé. Ociosa: apagada, com uma brasa mínima. Ativa: chama laranja #F97316 e faíscas âmbar. N1 a N3: mais tubos e chaminés.
**Art Bible Anchors:** §1 P1 (laranja = forja), §2, §3. **Generation Prompt:** prompt base + "iron furnace with chimney". **Status:** Needed

## ASSET-027 — Caixa embrulhada (estação recém-liberada)

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | 48×48 px, 1 quadro fechado e 4 de abertura |
| Format | PNG RGBA |
| Naming | `station_crate_closed.png`, `station_crate_open.png` |

**Visual Description:** caixa de madeira embrulhada em papel pardo com o selo da Empresa (diamante sem letras). Abre ao primeiro uso e revela a estação.
**Art Bible Anchors:** §1 P3 (a Empresa é polida e sem nome), §2. **Generation Prompt:** prompt base + "wrapped wooden crate, brown paper, blank diamond seal". **Status:** Needed

## ASSET-028 — Terminal

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | pegada 2×2, tela 48×72 px |
| Format | PNG RGBA |
| Naming | `station_terminal_idle.png` (2 quadros), `station_terminal_active.png` (4 quadros) |

**Visual Description:** moldura de ferro retangular com o cristal rúnico no topo. Única fonte de luz ciano do pátio; sem laranja ambiente. Ativo: o cristal pulsa e a tela acende.
**Art Bible Anchors:** §2 (terminal), §3 (moldura retangular), §4. **Generation Prompt:** prompt base + "iron frame terminal with rune crystal on top". **Status:** Needed

## ASSET-029 — Chão e paredes do pátio

| Field | Value |
|-------|-------|
| Category | Environment / tiles |
| Dimensions | tiles de 24×24 px |
| Format | PNG RGBA |
| Naming | `tile_floor_stone_01.png` a `_06.png`; `tile_wall_iron_straight.png`, `_corner.png`, `_door.png` |

**Visual Description:** pedra escura (#1E2430, #2E3748) e ferro (#6E7781), com desgaste e desalinho leve, sempre dentro da grade. Seis variações de chão para evitar repetição visível.
**Art Bible Anchors:** §1 P3, §2 (pátio), §3 (geometria de ambiente). **Generation Prompt:** "pixel art seamless 24x24 dark stone floor tile, worn, limited palette". **Status:** Needed

## ASSET-030 — Arena (cenário)

| Field | Value |
|-------|-------|
| Category | Environment |
| Dimensions | 192×168 px (8×6 células mais altura do gradil) |
| Format | PNG RGBA |
| Naming | `arena_base.png`; camadas de luz `arena_light_wait.png`, `arena_light_fight.png`, `arena_light_result.png` |

**Visual Description:** ringue redondo desenhado à mão (a única grande curva do jogo), gradil de barras verticais, runas no chão. Em espera: runas apagadas, luz fria. Na luta: maior contraste, runas ciano acesas. Resultado: âmbar sobe na vitória; na derrota a luz cai por zonas.
**Art Bible Anchors:** §2 (arena, vitória, derrota), §3, §4. **Generation Prompt:** "pixel art round gated arena, hand-drawn circle, vertical iron bars, cyan runes on stone floor, dark". **Status:** Needed

## ASSET-031 — Props do pátio

| Field | Value |
|-------|-------|
| Category | Environment / props |
| Dimensions | ver abaixo |
| Format | PNG RGBA |

- **Caixotes carimbados:** `prop_crate_a.png` (24×24), `prop_crate_b.png` (48×24), `prop_crate_c.png` (48×48), com o diamante estampado. Cenário e ponto de entrega das caixas; sem clique.
- **Rádio:** `prop_radio_idle.png` e `prop_radio_talk.png` (4 quadros), 24×24, madeira #5A4A42 e latão #7A6358. Único objeto "caloroso" do pátio.
- **Lanterna rúnica:** `prop_lantern.png`, 24×48, 2 quadros. Luz ciano fraca, não âmbar, para respeitar "calor só nas estações ativas".

**Art Bible Anchors:** §1 P3, §2 (pátio). **Generation Prompt:** prompt base + "stamped crates" / "wooden and brass radio" / "iron lantern with cyan rune light". **Status:** Needed

## ASSET-032 — Marca da Empresa

| Field | Value |
|-------|-------|
| Category | UI / ícone |
| Dimensions | 24×24 px e 12×12 px |
| Format | PNG RGBA |
| Naming | `icon_company_mark.png`, `stamp_company_mark.png` |

**Visual Description:** diamante sem letras, em off-white #D8DEE9 e cinza; o carimbo nunca é vermelho. Também serve de papel de parede do terminal.
**Art Bible Anchors:** §1 P3, §4. **Generation Prompt:** "pixel art 24x24 blank diamond emblem, off-white, no text". **Status:** Needed

## Pendências

1. Verde de "posição válida" na Planta conflita com o verde exclusivo do goblin; propor ciano ou off-white com ícone na spec de UX.
2. Pegadas e telas dependem do tamanho do pátio, ainda indefinido.
3. Seção 8 da art bible não escrita.
4. Ícones de planta baixa da Planta ficam para a spec de UI.
