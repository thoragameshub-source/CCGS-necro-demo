<!-- PROTOTYPE - NOT FOR PRODUCTION -->
<!-- Question: criatura por pecas (Node2D + AnimationPlayer) dao peso e legibilidade a 640x360? -->
<!-- Date: 2026-12-06 -->
# art-slice-godot

**Status:** in-progress (build 1 pronto para avaliacao humana; veredito PROCEED/PIVOT/KILL pendente).

## Hipotese
Com a criatura animada por pecas rigidas e os sprites aprovados, a 640x360 em escala inteira, a arena transmite peso e legibilidade: silhueta distinguivel, golpe com peso (hit-stop, shake, flash) e paleta/luz aceitas.

## Como rodar
Godot 4.7.2 (`F:\Dowloads\Godot_v4.7.2-stable_win64.exe\`). `godot --headless --path . --import` na primeira vez; depois abrir o projeto e rodar.
Controles: WASD/setas ou clique andam; E perto da Arena abre a luta; E solta a criatura; E continua; Esc sai.
Teste de fluxo: `--keys=TECLA@segundos,...` injeta teclas; `--walkfor=s` para o auto-andar.
Capturas: `godot --path . -- --start=patio|arena|fight --cap=1.0,3.0 --out=<pasta> --prefix=nome --quit [--walk=east]`.

## Escopo
Dentro: criatura por pecas (idle/attack/hurt/death), arena de 1 rodada roteirizada (Cacador, Arqueiro, Brutamontes; gatilhos Fogo, Instavel, Gelo, Sombra; flash, hit-stop, shake, barras com tween, 3 luzes), patio com goblin 4 direcoes e estacoes animadas, HUD de topo, fade entre telas.
Fora: Alquimia, Forja, Armamento, Terminal, economia, minigames, loja, planta, save, audio, conjuradores, cards da arena.
Desvio do plano: Node2D + AnimationPlayer no lugar de Skeleton2D (pecas rigidas, sem malha).

## Feedback do primeiro teste humano (build 7)
- **Estacoes nao interativas:** agora clicaveis e usaveis com E ou clique (longe: o goblin anda ate a estacao e usa). Arena abre a luta; Terminal, Ressurreicao, Juncao e Deposito mostram o estado ativo da arte por 2,5 s e a legenda "SO ANIMACAO (FORA DO ESCOPO)". Nenhuma logica de estacao foi implementada.
- **Goblin de re:** os arquivos `east` e `west` da arte estao trocados (east aparece virado para a esquerda). Corrigido por mapeamento em `patio.gd`; conferido andando para os dois lados. Vale corrigir/renomear na origem do pipeline de arte.
- **Layout do patio:** posicoes seguem `art-necromancia-corporativa/ARTEFATO/concepts/A4-29/concept_v01.png` (Terminal no canto superior esquerdo, Ressurreicao ao lado, Juncao embaixo a esquerda, caixotes a direita, boca da Arena embaixo a direita). Alquimia, Armamento e Forja do concept ficam fora (sem sprite).

## Achados do build 1 (evidencia em `production/qa/evidence/slice_*.png`)
- **Criatura = bloco (build 1).** As 5 pecas 64x64 se sobrepoem na mesma area; o cranio cobre torso e bracos e as pernas somem atras do torso. Evidencia: `slice_arena_*.png`.
- **Reposicionamento (build 2, `OFFSETS` em `creature_view.gd`):** cabeca +20 px acima, bracos 15 px a frente, pernas 16 px abaixo (atras do torso), asas recuadas. A silhueta passa a ler cranio, torso, bracos, pernas e asa; animacoes e gatilho de Fogo seguem legiveis. Evidencia: `slice_v3_0.4.png`, `slice_v3f_*.png`. Ressalva (resolvida no build 3): a criatura ficava com ~75 px de altura contra ~48 px dos inimigos; confirmar se a diferenca de escala e desejada. Runa no peito fica parcialmente coberta pelos bracos.
- **Escala (build 3):** testei compactar os `OFFSETS` (altura ~55 px, mas a silhueta voltou a virar bloco, pernas escondidas) e `BODY_SCALE = 0.75` mantendo a abertura da v2 (altura ~56 px, silhueta preservada). Ficou o 0.75. Custo: escala nao inteira na criatura, entao os pixels ficam levemente irregulares; ela segue um pouco maior que o Cacador (~44 px) e parecida com o Brutamontes (~54 px). Evidencia: `slice_v4_0.4.png` (compacto), `slice_v5_0.4.png` (escala 0.75).
- **Brutamontes (build 4):** tinha pouco contraste com o piso e com o trilho da arena. Contorno escuro de 1 px por shader (`outline_amount` em `canvas_fx_flash.gdshader`), aplicado a todos os inimigos para manter coerencia; separou a silhueta. O corpo claro ainda e proximo do trilho ao fundo (ele fica na borda). Build 5: espacamento dos inimigos de 50 para 45 px (`_enemy_pos` em `arena.gd`), o Brutamontes saiu da borda e ficou sobre o piso. Evidencia: `slice_v6_0.4.png` (contorno), `slice_v7_0.4.png` (afastado), `slice_v5_0.4.png` (antes).
- Flash branco, hit-stop e shake leem bem; o inimigo some em silhueta branca no golpe.
- **Luta encurtada (build 6):** de cerca de 20 s para cerca de 11 s ate o resultado (esperas por turno reduzidas em `arena.gd`). Conferida por sequencia de 64 quadros a cada 0,25 s.
- **Colisoes em movimento:** investida da criatura (+15 px) e do inimigo (-14 px) nao se tocam; flash, gatilhos e numeros nao se cobrem de forma que atrapalhe. Unico contato: o corpo do Arqueiro tocava a mao do Brutamontes quando este avancava; corpos agora somem em ~1,2 s em vez de ~2 s. Conferido em `slice_v8_*.png`; a sequencia completa nao foi guardada.
- Texto do resultado cai sobre o centro claro do piso (legivel, mas apertado).
- **Fluxo testado por entrada injetada** (`--keys=E@3.0,CLICK_x_y@t,ESC@t`, `--walk=east --walkfor=1.6`; clique em coordenadas do jogo, convertidas para a janela): goblin chega perto da Arena e mostra "E: ARENA"; E ou clique na arena fazem fade e abrem a espera; E solta a criatura; Esc durante a luta e ignorado; ao fim, E ou Esc no resultado voltam ao patio com fade; Esc na espera tambem volta; clique com a arena longe nao abre (o goblin anda ate la); clique no chao depois da volta move o goblin. Sem erros no log. Correcao no jogo: `patio.gd` lia a posicao do mouse do sistema; agora usa a do evento. Nao testado: toque, Web, mouse fisico. Sequencias nao guardadas em `evidence/`.
