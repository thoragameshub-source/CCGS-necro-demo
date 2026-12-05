# Asset Specs — System: Criatura

> **Source**: design/gdd/criatura.md (Core Rules 1, 8, 9; Visual/Audio Requirements); referências em Art-ref/referencias (R08, R12, R14, R19)
> **Art Bible**: design/art/art-bible.md (Seções 1–4; a Seção 8 ainda não existe, então dimensões e quadros são propostas)
> **Generated**: 2026-12-05
> **Status**: 10 assets specced / 0 approved / 0 in production / 0 done
> **Revisão**: modo solo, art-director e technical-artist pulados; restrições técnicas não validadas.

## Bloco compartilhado

- **Formato:** PNG RGBA, fundo transparente, sem anti-aliasing, filtro Nearest, sem mipmaps, escala em números inteiros. Nomes em `snake_case`.
- **Contorno:** 1 px #282825, o mesmo do goblin.
- **Orientação:** a criatura olha para leste (arena: criatura à esquerda, inimigos à direita). Uma direção só.
- **Tela das peças:** 64×64 px, com a **origem do rig no mesmo ponto em todas**, para empilhar sem ajuste.
- **Animação:** rig de recortes (peças em pose neutra presas a pivôs, animadas por transformação); quadros desenhados à mão só em ataque e morte.
- **Forma (§3):** orgânica, quebrada, com emendas e costuras visíveis; volumes empilhados, sem simetria perfeita.
- **Cor:** base e meio da paleta (#12151C a #7A6358, #6E7781); off-white #D8DEE9 para costuras. Vermelho só em sangue e alerta. O verde é exclusivo do goblin.
- **Cor por tipo (proposta):** Físico off-white #D8DEE9; Fogo laranja #F97316 (exceção ao laranja de forja); Gelo #7DD3FC (brilho #E0F2FE); Sombra #8B5CF6 (sombra #4B2E9E, brilho #C4B5FD); §4. Todo tipo tem também ícone de forma própria.
- **Prompt base:** "pixel art, side view, dark fantasy undead creature part, muted flesh and iron tones, visible stitches, single 1px outline #282825, limited palette, no anti-aliasing, transparent background". **Negative:** "smooth gradients, glow outside the rune, extra saturated colors, 3D render, blurred edges, emoji style".

## ASSET-005 — Torsos (2 peças)

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | 2 arquivos de 64×64 px |
| Format | PNG RGBA |
| Naming | `creature_torso_remendado.png`, `creature_torso_reforcado.png` |

**Visual Description:** Remendado: torso magro, costurado, de pano e carne, aparência frágil. Reforçado: torso largo com placas de ferro e rebites, mais robusto. Ambos assimétricos, com ponto de encaixe visível para as demais peças.
**Art Bible Anchors:** §3 (criatura orgânica e quebrada, emendas visíveis); §1 P2 (silhueta legível em cinza chapado).
**Generation Prompt:** prompt base + "torso only, patched thin cloth and flesh" / "torso only, wide iron plates and rivets". **Status:** Needed

## ASSET-006 — Membros superiores (2 peças)

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | 2 arquivos de 64×64 px |
| Format | PNG RGBA |
| Naming | `creature_arms_harpia.png`, `creature_arms_golem.png` |

**Visual Description:** Garras de Harpia: braços finos e curvos com garras longas. Braços de Golem: blocos de pedra rachada, pesados.
**Art Bible Anchors:** §3, §1 P2. **Generation Prompt:** prompt base + "harpy talon arms, thin and curved" / "golem stone arms, cracked blocks". **Status:** Needed

## ASSET-007 — Membros inferiores (2 peças)

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | 2 arquivos de 64×64 px |
| Format | PNG RGBA |
| Naming | `creature_legs_lobo.png`, `creature_legs_golem.png` |

**Visual Description:** Patas de Lobo: pernas digitígradas, ágeis, com pelo curto. Pernas de Golem: colunas curtas e pesadas de pedra.
**Art Bible Anchors:** §3, §1 P2. **Generation Prompt:** prompt base + "wolf digitigrade hind legs" / "golem short stone pillar legs". **Status:** Needed

## ASSET-008 — Cabeças (2 peças)

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | 2 arquivos de 64×64 px |
| Format | PNG RGBA |
| Naming | `creature_head_cerbero.png`, `creature_head_elmo_osso.png` |

**Visual Description:** Crânio de Cérbero: crânio canino de mandíbula larga. Elmo de Osso: elmo fechado de osso, olhos em fenda.
**Art Bible Anchors:** §3, §1 P2. **Generation Prompt:** prompt base + "cerberus skull head, wide jaw" / "closed bone helm, eye slits". **Status:** Needed

## ASSET-009 — Sobressalentes (2 peças)

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | 2 arquivos de 64×64 px |
| Format | PNG RGBA |
| Naming | `creature_spare_asas_morcego.png`, `creature_spare_escamas_basilisco.png` |

**Visual Description:** Asas de Morcego: membrana rasgada com nervuras. Escamas de Basilisco: placas sobrepostas nas costas. Ambas aumentam a silhueta de cima.
**Art Bible Anchors:** §3, §1 P2. **Generation Prompt:** prompt base + "torn bat wings on back" / "basilisk scales plates on back". **Status:** Needed

## ASSET-010 — Corpo montado, inerte

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | 64×64 px |
| Format | PNG RGBA |
| Naming | `creature_body_inert.png` |

**Visual Description:** pose caída da criatura montada, sem brilho e sem runa. É a leitura da Junção antes da Ressurreição; o brilho só acende com a runa.
**Art Bible Anchors:** §2 (estado do pátio: estação ociosa apagada); §3.
**Generation Prompt:** prompt base + "assembled corpse lying slumped, no glow". **Status:** Needed

## ASSET-011 — Animações da criatura

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | rig + folhas de 64×64 px (ataque 4 quadros, morte 6 quadros) |
| Format | PNG RGBA |
| Naming | `creature_attack_east.png`, `creature_death_east.png`; parada, dano e vitória pelo rig |

**Visual Description:** parada, dano e vitória por transformação de pivôs; ataque e morte desenhados. Na morte as peças se separam e caem, e a luz do ringue se apaga por zonas (§2, derrota).
**Art Bible Anchors:** §1 P2 (movimento é o apelo; custo concentrado nas ações de destaque); §2 (vitória e derrota diferem por luz).
**Generation Prompt:** prompt base + "attack lunge, 4 frames" / "body falling apart into pieces, 6 frames". **Status:** Needed

## ASSET-012 — Runas no peito (5)

| Field | Value |
|-------|-------|
| Category | Sprite / 2D |
| Dimensions | 16×16 px, 2 quadros de pulso por runa |
| Format | PNG RGBA |
| Naming | `creature_rune_basica.png`, `_instavel.png`, `_fogo.png`, `_gelo.png`, `_sombra.png` |

**Visual Description:** brilho no peito. Básica off-white estável; Instável off-white com pulso irregular e marca em zigue-zague; Fogo laranja; Gelo ciano claro; Sombra violeta. Cada runa tem forma própria, não só cor.
**Art Bible Anchors:** §1 P1 (cor diz a função); §4 (backup de daltonismo: forma e animação).
**Generation Prompt:** "pixel art 16x16 rune glow on chest, [type color], 2-frame pulse, transparent background". **Status:** Needed

## ASSET-013 — Efeitos de gatilho (4)

| Field | Value |
|-------|-------|
| Category | VFX |
| Dimensions | 64×64 px, 4 a 6 quadros cada |
| Format | PNG RGBA |
| Naming | `vfx_trigger_fogo.png`, `vfx_trigger_gelo.png`, `vfx_trigger_sombra_cura.png`, `vfx_trigger_instavel.png` |

**Visual Description:** Fogo: golpe de chama no 1º inimigo. Gelo: geada sobre o inimigo que não revida. Sombra: nuvem violeta de cura. Instável: faíscas de intensidade variável. Cada um muda pela forma, não só pela cor.
**Art Bible Anchors:** §1 P1, §4 (backups). **Generation Prompt:** "pixel art VFX, [effect], 5 frames, transparent background, limited palette". **Status:** Needed

## ASSET-014 — Ícones de tipo (compartilhado com Inimigos)

| Field | Value |
|-------|-------|
| Category | UI / ícone |
| Dimensions | 4 arquivos de 24×24 px |
| Format | PNG RGBA |
| Naming | `icon_type_fisico.png`, `icon_type_fogo.png`, `icon_type_gelo.png`, `icon_type_sombra.png` |

**Visual Description:** formas distintas por tipo: Físico quadrado, Fogo chama, Gelo cristal, Sombra crescente. Backup de daltonismo para a cor do tipo.
**Art Bible Anchors:** §3 (gramática de forma da UI: formas distintas), §4 (backup de daltonismo).
**Generation Prompt:** "pixel art 24x24 icon, [shape], single outline, flat colors". **Status:** Needed

## Pendências

1. ~~Hex de Gelo e Sombra~~ resolvido em 2026-12-05 (art bible §4).
2. A Instável usa off-white pulsante, e não ciano claro como a §4 prevê; atualizar a §4 ou ajustar aqui.
3. Laranja do Fogo como exceção ao laranja de forja.
4. Seção 8 da art bible não escrita.
5. Tipos de runa são provisórios no GDD; se mudarem, runas e ícones mudam.
