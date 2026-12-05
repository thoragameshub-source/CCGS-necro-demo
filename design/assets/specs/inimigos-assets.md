# Asset Specs — System: Inimigos

> **Source**: design/gdd/inimigos.md (Core Rules 1 e 6; Visual/Audio Requirements); referências em Art-ref/referencias (R08, R12, R13, R14, R19)
> **Art Bible**: design/art/art-bible.md (Seções 1–4; a Seção 8 ainda não existe, então dimensões e quadros são propostas)
> **Generated**: 2026-12-05
> **Status**: 7 assets specced / 0 approved / 0 in production / 0 done
> **Revisão**: modo solo, art-director e technical-artist pulados; restrições técnicas não validadas.

## Bloco compartilhado

- **Formato:** PNG RGBA, fundo transparente, sem anti-aliasing, filtro Nearest, sem mipmaps, escala em números inteiros. Nomes `enemy_<nome>_<estado>_west.png`, em `snake_case`.
- **Contorno:** 1 px #282825, o mesmo do goblin.
- **Orientação:** inimigos olham para oeste (a criatura está à esquerda). Uma direção só.
- **Quadros por inimigo:** parado 4 (loop), ataque 4, levar dano 2, morte 5.
- **Tela:** 48×48 px, exceto o Brutamontes (64×64).
- **Forma (§3):** caçadores verticais e angulares, equipamento padronizado, linhas retas (capa, escudo, lança). Leem como "gente em formação", em contraste com as curvas irregulares da criatura.
- **Cor:** base e meio da paleta; ferro #6E7781 e couro #5A4A42. Vermelho só em sangue e alerta. O verde é exclusivo do goblin.
- **Cor por tipo (proposta):** Físico off-white #D8DEE9; Fogo laranja #F97316 (exceção); Gelo #7DD3FC (brilho #E0F2FE); Sombra #8B5CF6 (sombra #4B2E9E, brilho #C4B5FD); §4.
- **Prompt base:** "pixel art, side view facing left, dark fantasy monster hunter, standardized worn gear, vertical angular silhouette, muted iron and leather tones, single 1px outline #282825, limited palette, no anti-aliasing, transparent background". **Negative:** "smooth gradients, saturated colors, glow, 3D render, blurred edges, emoji style, gore excess".

## ASSET-015 — Caçador

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | 48×48 px por quadro; folhas por estado |
| Format | PNG RGBA |
| Naming | `enemy_cacador_idle_west.png`, `_attack_west`, `_hit_west`, `_death_west` |

**Visual Description:** humano reto, armadura leve, espada curta e escudo. A forma-base de "gente em formação".
**Art Bible Anchors:** §3 (caçadores verticais e angulares), §1 P2. **Generation Prompt:** prompt base + "short sword and shield, light armor". **Status:** Needed

## ASSET-016 — Arqueiro

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | 48×48 px por quadro |
| Format | PNG RGBA |
| Naming | `enemy_arqueiro_idle_west.png`, `_attack_west`, `_hit_west`, `_death_west` |

**Visual Description:** vertical e fino, capuz e arco comprido. A silhueta mais alta e mais fina do grupo.
**Art Bible Anchors:** §3, §1 P2. **Generation Prompt:** prompt base + "hooded, long bow, thin tall". **Status:** Needed

## ASSET-017 — Brutamontes

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | 64×64 px por quadro |
| Format | PNG RGBA |
| Naming | `enemy_brutamontes_idle_west.png`, `_attack_west`, `_hit_west`, `_death_west` |

**Visual Description:** largo e baixo, armadura pesada e maça. A maior massa retangular da fila.
**Art Bible Anchors:** §3, §1 P2. **Generation Prompt:** prompt base + "wide heavy plate armor, mace, bulky". **Status:** Needed

## ASSET-018 — Piromante

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | 48×48 px por quadro |
| Format | PNG RGBA |
| Naming | `enemy_piromante_idle_west.png`, `_attack_west`, `_hit_west`, `_death_west` |

**Visual Description:** robe com cajado de chama; aura laranja (ASSET-021). Silhueta vertical.
**Art Bible Anchors:** §1 P1 (cor diz a função; laranja do Fogo é exceção), §3. **Generation Prompt:** prompt base + "robe, fire staff". **Status:** Needed

## ASSET-019 — Criomante

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | 48×48 px por quadro |
| Format | PNG RGBA |
| Naming | `enemy_criomante_idle_west.png`, `_attack_west`, `_hit_west`, `_death_west` |

**Visual Description:** robe com cajado de cristal; aura ciano claro (ASSET-021).
**Art Bible Anchors:** §1 P1, §3. **Generation Prompt:** prompt base + "robe, crystal staff". **Status:** Needed

## ASSET-020 — Exorcista

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | 48×48 px por quadro |
| Format | PNG RGBA |
| Naming | `enemy_exorcista_idle_west.png`, `_attack_west`, `_hit_west`, `_death_west` |

**Visual Description:** túnica com símbolo sagrado e livro; aura violeta (ASSET-021).
**Art Bible Anchors:** §1 P1, §3. **Generation Prompt:** prompt base + "tunic with holy symbol, book". **Status:** Needed

## ASSET-021 — Auras de conjurador (3)

| Field | Value |
|-------|-------|
| Category | VFX |
| Dimensions | 48×48 px, loop de 4 quadros |
| Format | PNG RGBA |
| Naming | `vfx_aura_fogo.png`, `vfx_aura_gelo.png`, `vfx_aura_sombra.png` |

**Visual Description:** aura na cor do tipo de ataque, atrás do conjurador. Cada tipo muda também de forma (chama, cristais, névoa), não só de cor.
**Art Bible Anchors:** §1 P1, §4 (backup de daltonismo). **Generation Prompt:** "pixel art aura loop, 4 frames, [fire/ice/shadow], transparent background". **Status:** Needed

## Pendências

1. ~~Hex de Gelo e Sombra~~ resolvido em 2026-12-05 (art bible §4).
2. Laranja do Fogo como exceção ao laranja de forja.
3. Seção 8 da art bible não escrita.
4. Ícones de tipo ficam em `criatura-assets.md` (ASSET-014), compartilhados.
