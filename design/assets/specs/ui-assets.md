# Asset Specs — System: UI e HUD

> **Source**: design/ux/hud.md, interaction-patterns.md, terminal.md, arena.md, estacoes.md, balanco-resultados.md, tela-inicial.md; GDDs com UI Requirements; referências em Art-ref/referencias (R17, R21, R22)
> **Art Bible**: design/art/art-bible.md (Seções 1–4; a Seção 7 e a Seção 8 ainda não existem, então direção de UI e medidas são propostas)
> **Generated**: 2026-12-05
> **Status**: 13 assets specced / 0 approved / 0 in production / 0 done
> **Revisão**: modo solo, art-director e technical-artist pulados; restrições técnicas não validadas.
> **Escopo**: só a arte. Layout, estados e toques estão nos specs de UX acima.

## Bloco compartilhado

- **Formato:** PNG RGBA, fundo transparente, sem anti-aliasing, filtro Nearest, sem mipmaps, escala em números inteiros. Nomes em `snake_case`. Peças esticáveis são nine-slice com margem de 8 px.
- **Forma (§3):** retângulos de canto reto ou chanfrado de 1 px, sem círculo liso, sem emoji. Alinhamento na **sub-grade de 8 px** (24 px e 40 px são múltiplos de 8).
- **Cor (§4):** painéis #1E2430 e #2E3748, bordas #6E7781, texto off-white #D8DEE9, destaque ciano #38BDF8, âmbar #FBBF24 só para valor ou ação ativa, vermelho #DC2626 em ícones e barras e #F87171 só em texto. Sem madeira, sem ruído, sem dither.
- **Contraste:** texto ≥ 4,5:1 sobre os painéis (a confirmar com medição). Estado nunca só por cor: foco, desabilitado e alerta têm forma própria.
- **Prompt base:** "pixel art UI element, dark iron panel, flat colors #1E2430 #2E3748 #6E7781, off-white text #D8DEE9, cyan accent #38BDF8, clean rectangular, 1px outline #282825, no anti-aliasing, transparent background". **Negative:** "ornate gears, candles, wood, noise, dithering, rounded smooth shapes, emoji style, 3D render".
- **Âncoras comuns:** §1 P3 (a UI é a Empresa, limpa e ordenada), §3 (gramática de forma da UI), §4 (paleta de UI e backups de daltonismo).

## ASSET-041 — Fonte bitmap pt-BR

| Field | Value |
|-------|-------|
| Category | UI / fonte |
| Dimensions | 12 px (avanço 7, linha 16) e 8 px (avanço 5) |
| Format | PNG atlas + `.fnt` |
| Naming | `font_ui_12.png` + `.fnt`, `font_ui_8.png` + `.fnt` |

**Visual Description:** ASCII, acentos pt-BR (áàâãéêíóôõúüç e maiúsculas), números tabulares e símbolos desenhados (✓ ✗ ● ◄ ► ▲ ▼ − · ← →). Desenhada à mão, sem risco de licença. Limites de caracteres do P3 do UX valem.
**Generation Prompt:** não se aplica (desenho manual). **Status:** Needed

## ASSET-042 — Painéis e molduras

| Field | Value |
|-------|-------|
| Category | UI |
| Dimensions | nine-slice (margem 8 px); barras 640×40 |
| Format | PNG RGBA |
| Naming | `ui_panel_solid.png`, `ui_panel_glass.png` (translúcido), `ui_modal_frame.png`, `ui_bar_status.png`, `ui_bar_actions.png` |

**Visual Description:** painéis de ferro escuro lisos, borda #6E7781 de 1 px; o translúcido deixa o pátio aparecer; a barra de estado e a de ações seguem a moldura P5 (40 px, margem de 8 px). **Status:** Needed

## ASSET-043 — Botões

| Field | Value |
|-------|-------|
| Category | UI |
| Dimensions | 208×40 (nine-slice); ícone 40×40; toggle 48×24 |
| Format | PNG RGBA |
| Naming | `ui_btn_primary_{normal,focus,pressed,disabled}.png`, `ui_btn_secondary_*.png`, `ui_btn_icon_*.png`, `ui_btn_back.png`, `ui_btn_mute_{on,off}.png`, `ui_btn_fullscreen.png`, `ui_toggle_{on,off}.png` |

**Visual Description:** primário: retângulo cheio com borda dupla ciano; secundário: só contorno. Foco por contorno duplo com entalhe, desabilitado por borda tracejada, pressionado desce 1 px. Estados distintos por forma, não só por cor. **Status:** Needed

## ASSET-044 — Listas e abas

| Field | Value |
|-------|-------|
| Category | UI |
| Dimensions | linha 220×40; aba 124×40 |
| Format | PNG RGBA |
| Naming | `ui_row_{normal,selected,disabled}.png`, `ui_tab_{active,inactive}.png`, `ui_page_prev.png`, `ui_page_next.png` |

**Visual Description:** linha selecionada com barra ciano à esquerda e fundo mais claro; desabilitada com borda tracejada; aba ativa mais alta e aberta para o conteúdo. **Status:** Needed

## ASSET-045 — HUD do pátio

| Field | Value |
|-------|-------|
| Category | UI / HUD |
| Dimensions | faixas 640×40, 600×32 e 624×40; marcas 12×12 |
| Format | PNG RGBA |
| Naming | `ui_hud_top.png`, `ui_hud_note.png`, `ui_hud_coach.png`, `ui_pip_round_{empty,full}.png`, `ui_goal_ok.png`, `ui_goal_fail.png` |

**Visual Description:** faixas translúcidas que não cobrem nenhuma estação. Pips de rodada cheios ou vazios; marcas ✓ e ✗ com formas distintas, além da cor. **Status:** Needed

## ASSET-046 — Ícones de sistema

| Field | Value |
|-------|-------|
| Category | UI / ícone |
| Dimensions | 24×24 e 12×12 |
| Format | PNG RGBA |
| Naming | `icon_coin`, `icon_upgrade_point`, `icon_mail_new` (● com pulso lento), `icon_alert` (triângulo com entalhe, vermelho), `icon_lock`, `icon_level_pip_{off,on}` |

**Visual Description:** formas próprias e legíveis a 12×12; moeda em âmbar (valor); alerta com triângulo e entalhe, não só vermelho. **Status:** Needed

## ASSET-047 — Terminal

| Field | Value |
|-------|-------|
| Category | UI |
| Dimensions | papel de parede 640×280; ícones de app 96×64 |
| Format | PNG RGBA |
| Naming | `terminal_wallpaper.png`, `terminal_app_{shopping,relatorio,emails,manutencao,planta}.png` (2 estados), `terminal_panel_expediente.png`, `terminal_crystal_frame.png` |

**Visual Description:** papel de parede escuro com a marca da Empresa (diamante sem letras); ícones de app com silhueta única; moldura de ferro com brilho ciano do cristal rúnico, a única luz do estado (§2).
**Art Bible Anchors:** §2 (terminal), §3, §4. **Status:** Needed

## ASSET-048 — Arena UI

| Field | Value |
|-------|-------|
| Category | UI / HUD |
| Dimensions | vida 160×16; controles e slot 40×40; resultado 64×64 |
| Format | PNG RGBA |
| Naming | `ui_hp_frame.png`, `ui_hp_fill_creature.png`, `ui_hp_fill_enemy.png`, `ui_card_creature.png`, `ui_card_enemy.png`, `ui_ctrl_{pause,speed_1x,speed_2x,speed_4x,skip}.png`, `ui_potion_slot.png`, `ui_eff_up.png`, `ui_eff_shield.png`, `ui_result_win.png`, `ui_result_lose.png` |

**Visual Description:** barra de vida da criatura em teal com marca de losango no início; do inimigo em off-white com marca de quadrado; vida baixa vira vermelho com entalhe. Marcas de eficácia: seta para cima (fraco) e escudo (resistente). Ícones de vitória e derrota diferem por forma e luz, não só por cor.
**Art Bible Anchors:** §2 (vitória e derrota), §3, §4. **Status:** Needed

## ASSET-049 — Feedback de luta

| Field | Value |
|-------|-------|
| Category | UI / VFX |
| Dimensions | glifos da fonte tingidos; flash 32×32 |
| Format | PNG RGBA |
| Naming | `vfx_hit_flash.png` (3 quadros, 0,15 s), `ui_tag_frozen.png` |

**Visual Description:** números com contorno de 1 px #12151C e subida de 0,9 s: dano off-white, eficaz âmbar com seta, fraco cinza com escudo, revide #F87171, cura teal. A etiqueta "congelado" em ciano claro. Nada pisca acima de 3 Hz.
**Art Bible Anchors:** §1 P1, §4 (backup por forma e texto). **Status:** Needed

## ASSET-050 — UI das estações

| Field | Value |
|-------|-------|
| Category | UI |
| Dimensions | encaixe 40×40; barra do minigame 240×24; pré-visualização 160×160 |
| Format | PNG RGBA |
| Naming | `ui_slot_part_{empty,filled,selected,locked}.png`, `ui_minigame_bar.png`, `ui_minigame_marker.png`, `ui_minigame_zone_{normal,good,great}.png`, `ui_mg_result_{normal,good,great}.png`, `ui_preview_frame.png` |

**Visual Description:** encaixe com 4 estados de forma própria; zonas do minigame normal, bom e ótimo marcadas com 1, 2 e 3 marcas, além da cor; moldura de pré-visualização com fundo escuro e borda de ferro. **Status:** Needed

## ASSET-051 — Planta

| Field | Value |
|-------|-------|
| Category | UI |
| Dimensions | tile 24×24; plantas na pegada de cada estação |
| Format | PNG RGBA |
| Naming | `ui_plant_grid.png`, `ui_plant_{juncao,ressurreicao,armamento,alquimia,forja,terminal,arena}.png`, `ui_plant_valid.png`, `ui_plant_invalid.png` |

**Visual Description:** plantas baixas em silhueta chapada, uma cor por estação, na grade de 24 px. Posição válida: ✓ e contorno ciano (**sem verde**). Inválida: ✗ vermelho com hachura diagonal.
**Art Bible Anchors:** §1 P1, §4. **Status:** Needed

## ASSET-052 — Cursores e feedback de clique

| Field | Value |
|-------|-------|
| Category | UI / VFX |
| Dimensions | cursores 16×16; marcador 24×24 |
| Format | PNG RGBA |
| Naming | `cursor_default.png`, `cursor_interact.png`, `cursor_blocked.png`, `fx_move_target.png` (4 quadros) |

**Visual Description:** marcador de destino em losango tracejado desenhado à mão, off-white (sem círculo liso). O realce de estação sob o ponteiro é contorno de 1 px off-white por shader. **Status:** Needed

## ASSET-053 — Logo e título

| Field | Value |
|-------|-------|
| Category | UI |
| Dimensions | cerca de 320×64 px |
| Format | PNG RGBA |
| Naming | `logo_title.png` |

**Visual Description:** "NECROMANCIA CORPORATIVA" em letras pixel off-white com o diamante da Empresa; sem pisca e sem luz forte, pelo aviso de fotossensibilidade da tela inicial.
**Art Bible Anchors:** §1 P3, §4. **Status:** Needed

## Pendências

1. A grade de 24 px do §3 contra as barras de 40 px do UX: adotar a sub-grade de 8 px e registrar no §3.
2. ~~Vermelho claro, Gelo e Sombra na Seção 4~~ resolvido em 2026-12-05.
3. A Seção 7 da art bible (UI/HUD) ainda não existe; estas specs antecipam as decisões dela.
4. Pulsos de UI abaixo de 3 Hz; conferir com design/accessibility-requirements.md.
5. O ornamento da R22 (engrenagens e velas) foi cortado de propósito.
6. Moeda em âmbar na HUD precisa de teste para não confundir com a poção Fúria.
