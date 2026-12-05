# Asset Specs — System: Equipamentos e Itens

> **Source**: design/gdd/armamento.md, alquimia.md, forja.md (Visual/Audio Requirements e Core Rules); criatura.md (catálogo de peças e runas); referências em Art-ref/referencias (R16)
> **Art Bible**: design/art/art-bible.md (Seções 1–4; a Seção 8 ainda não existe, então dimensões e quadros são propostas)
> **Generated**: 2026-12-05
> **Status**: 8 assets specced / 0 approved / 0 in production / 0 done
> **Revisão**: modo solo, art-director e technical-artist pulados; restrições técnicas não validadas.

## Bloco compartilhado

- **Ícones:** 24×24 px, PNG RGBA, fundo transparente, sem moldura (o slot é da UI), sem texto, sem anti-aliasing. Filtro Nearest, escala em números inteiros. Nomes em `snake_case`.
- **Contorno:** 1 px #282825. Silhueta própria por item, legível em cinza chapado a 24×24 (§1 P2).
- **Forma e cor:** ferro #6E7781, aço #A7B0B8, couro #5A4A42 e #7A6358, brilhos em off-white #D8DEE9. Cor só pela função (§1 P1): ciano para magia, âmbar e laranja para forja e calor. Nada de vermelho decorativo.
- **Camadas na criatura:** 64×64 px, com a mesma origem do rig do ASSET-005 a 009. A lâmina se prende ao pivô da mão e a placa ao peito.
- **Prompt base:** "pixel art 24x24 inventory icon, dark industrial necromancy, single 1px outline #282825, limited palette, no anti-aliasing, transparent background, no text". **Negative:** "smooth gradients, red decoration, 3D render, blurred edges, emoji style, frame border".

## ASSET-033 — Equipamentos de loja (2)

| Field | Value |
|-------|-------|
| Category | Sprite / ícone |
| Dimensions | ícones 24×24 px; camadas 64×64 px |
| Format | PNG RGBA |
| Naming | `icon_equip_lamina_enferrujada.png`, `icon_equip_placa_ferro.png`; `equip_lamina_enferrujada.png`, `equip_placa_ferro.png` |

**Visual Description:** Lâmina Enferrujada: espada curta, ferrugem em manchas, sem brilho. Placa de Ferro: placa peitoral simples, rebitada, apagada. Aparência de peça comum.
**Art Bible Anchors:** §3 (objetos de ferro retos e regulares), §1 P2. **Generation Prompt:** prompt base + "short rusty sword" / "plain riveted iron breastplate". **Status:** Needed

## ASSET-034 — Equipamentos forjados (4)

| Field | Value |
|-------|-------|
| Category | Sprite / ícone |
| Dimensions | ícones 24×24 px; camadas 64×64 px |
| Format | PNG RGBA |
| Naming | `icon_equip_lamina_afiada.png`, `_placa_reforcada`, `_escudo_ferro`, `_amuleto_elemental`; `equip_*.png` |

**Visual Description:** Lâmina Afiada: lâmina limpa com fio claro. Placa Reforçada: placa com reforços e rebites extras. Escudo de Ferro: escudo retangular no braço. Amuleto Elemental: pingente com três pedras (laranja, ciano e violeta). Todos levam um pequeno diamante da Empresa e têm acabamento um pouco melhor que os de loja.
**Art Bible Anchors:** §3, §1 P1 (as cores das pedras seguem o tipo), §4. **Generation Prompt:** prompt base + "clean sharp sword" / "reinforced breastplate" / "rectangular iron shield" / "pendant with three small stones". **Status:** Needed

## ASSET-035 — Runas, ícones de inventário (5)

| Field | Value |
|-------|-------|
| Category | Sprite / ícone |
| Dimensions | 24×24 px |
| Format | PNG RGBA |
| Naming | `icon_rune_basica.png`, `_instavel`, `_fogo`, `_gelo`, `_sombra` |

**Visual Description:** pedra ou tábua rúnica com glifo. Forma própria por runa: Básica retangular lisa, Instável com rachadura em zigue-zague, Fogo com glifo de chama, Gelo com cristal, Sombra com crescente. Cor do tipo por cima: off-white, laranja, Gelo #7DD3FC e Sombra #8B5CF6 (§4).
**Art Bible Anchors:** §1 P1, §4 (backup de daltonismo por forma). **Generation Prompt:** prompt base + "rune stone with [glyph]". **Status:** Needed

## ASSET-036 — Matérias-primas (6)

| Field | Value |
|-------|-------|
| Category | Sprite / ícone |
| Dimensions | ícones 24×24 px; versões de drop 12×12 px |
| Format | PNG RGBA |
| Naming | `icon_mat_couro_rachado.png`, `_ferro_bruto`, `_brasa`, `_geada`, `_po_sagrado`, `_aco_bruto`; `icon_drop_*.png` |

**Visual Description:** Couro Rachado: tira marrom rachada. Ferro Bruto: lingote irregular cinza. Brasa: pedaço de brasa laranja. Geada: cristal ciano. Pó Sagrado: montinho violeta num saquinho. Aço Bruto: barra retangular prateada polida.
**Art Bible Anchors:** §1 P1, §4. **Generation Prompt:** prompt base + "[material]". **Status:** Needed

## ASSET-037 — Ingredientes (2)

| Field | Value |
|-------|-------|
| Category | Sprite / ícone |
| Dimensions | 24×24 px |
| Format | PNG RGBA |
| Naming | `icon_ing_po_osso.png`, `icon_ing_bile_cinzenta.png` |

**Visual Description:** Pó de Osso: pilha de pó claro com um osso. Bile Cinzenta: frasco curto de líquido cinza espesso.
**Art Bible Anchors:** §1 P2, §4. **Generation Prompt:** prompt base + "pile of bone dust" / "short flask of thick grey bile". **Status:** Needed

## ASSET-038 — Poções (3)

| Field | Value |
|-------|-------|
| Category | Sprite / VFX / ícone |
| Dimensions | ícone 24×24; frasco lançado 16×16 (2 quadros); nuvem 48×48 (4 quadros); efeito 12×12 |
| Format | PNG RGBA |
| Naming | `icon_potion_reparo.png`, `_ferro`, `_furia`; `vfx_potion_burst_*.png`; `icon_status_cura.png`, `_resistencia`, `_forca` |

**Visual Description (recolorido na paleta):** Tônico de Reparo: frasco redondo, líquido teal #4FD1C5; ícone de gota. Elixir de Ferro: frasco quadrado, líquido cinza-azulado #6E7781; ícone de escudo. Frasco de Fúria: frasco pontudo, líquido âmbar; ícone de chama. Forma do frasco distinta por poção, para daltonismo.
**Art Bible Anchors:** §1 P1, §3 (formas por função), §4. **Generation Prompt:** prompt base + "round flask teal liquid" / "square flask blue-grey liquid" / "spiked flask amber liquid". **Status:** Needed

## ASSET-039 — Blueprint

| Field | Value |
|-------|-------|
| Category | Sprite / ícone |
| Dimensions | 24×24 px |
| Format | PNG RGBA |
| Naming | `icon_blueprint_base.png`, `_lamina`, `_placa`, `_escudo`, `_amuleto` |

**Visual Description:** rolo de papel azulado pálido com linhas ciano e o selo da Empresa (diamante sem letras); um glifo pequeno do item em cada variante.
**Art Bible Anchors:** §1 P3, §4. **Generation Prompt:** prompt base + "blueprint scroll, pale blue paper, cyan lines, blank diamond seal". **Status:** Needed

## ASSET-040 — Ícones das peças da criatura (10)

| Field | Value |
|-------|-------|
| Category | Sprite / ícone |
| Dimensions | 24×24 px |
| Format | PNG RGBA |
| Naming | `icon_part_torso_remendado.png`, `_torso_reforcado`, `_arms_harpia`, `_arms_golem`, `_legs_lobo`, `_legs_golem`, `_head_cerbero`, `_head_elmo_osso`, `_spare_asas_morcego`, `_spare_escamas_basilisco` |

**Visual Description:** versão redesenhada (não reduzida) de cada peça do ASSET-005 a 009, com a mesma silhueta dominante, legível a 24×24.
**Art Bible Anchors:** §3, §1 P2. **Generation Prompt:** prompt base + "[part]". **Status:** Needed

## Pendências

1. ~~Hex de Gelo, Sombra e violeta~~ resolvido em 2026-12-05 (art bible §4).
2. As cores recoloridas das poções diferem do GDD de Alquimia (verde, vermelho); atualizar o GDD ou a spec.
3. Fúria em âmbar divide a cor com o ganho de verba; checar a confusão em teste.
4. Seção 8 da art bible não escrita.
5. Moeda e ícones de verba ficam para a spec de UI.
