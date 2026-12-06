# Concept Prototype Report: art-slice-godot (fatia vertical de arte e feel)

> **Date**: 2026-12-06
> **Prototype Path**: Engine (Godot 4.7.2, GDScript)
> **Concept File**: design/game-brief.md

---

## Hypothesis

Se a criatura é animada por peças rígidas (`Node2D` + `AnimationPlayer`) com os sprites aprovados, a 640×360 em escala inteira, então a arena transmite peso e legibilidade — evidenciado por: silhueta de criatura e inimigos distinguível, golpe com peso (hit-stop, shake, flash) e paleta/luz aceitas.

Desvio do plano: `Skeleton2D` não foi usado; as peças são sprites rígidos, sem malha para deformar.

---

## Riskiest Assumption Tested

Que cinco peças de 64×64 montadas na mesma tela leiam como uma criatura "costurada" em movimento. **Não se sustentou de primeira**: a montagem ingênua virava um bloco (crânio cobrindo torso e braços, pernas escondidas). Com deslocamentos por peça (`OFFSETS` em `creature_view.gd`) a silhueta passou a ler. A suposição se sustenta com ressalvas: depende de posicionamento por encaixe, não de peças empilhadas na mesma tela.

---

## Approach

Fatia em Godot com os assets aprovados do build 4 (cópia em `prototypes/art-slice-godot/assets/`): criatura por peças (idle, ataque, dano, queda), arena de uma rodada roteirizada (Caçador, Arqueiro, Brutamontes, 4 gatilhos de runa, flash, hit-stop, shake, barras com tween, 3 luzes), pátio navegável com o goblin e as estações na disposição do concept A4-29, e o ciclo Depósito → Junção → Ressurreição → Arena (com Terminal). 8 builds em uma sessão, com screenshots em `production/qa/evidence/`.

**Path chosen:** Engine
**Reason for path:** a hipótese é de feel e de leitura visual na engine em que o jogo sai; o build 4 em HTML/Canvas já usava os mesmos assets e não permitia julgar movimento, luz nem peso.

**Shortcuts taken (intentional):**
- Luta roteirizada e determinística (valores fixos); a runa escolhida não altera a luta e os 4 gatilhos aparecem juntos como vitrine.
- Estações sem lógica de jogo: Junção, Ressurreição e Depósito só mudam o estado da arte; o Terminal tem conteúdo ilustrativo.
- Alquimia, Armamento e Forja fora (sem sprite). Pernas com uma só peça; a segunda opção aparece bloqueada.
- Sem áudio, sem economia, sem save, sem cards da arena.
- Luz do pátio: feixes do build 4 em loop de opacidade (o ponto fraco, ver Resultado).

---

## Result

Jogado por uma pessoa (o dono do projeto), no editor, em várias versões.

- **Arena:** "as interações na arena estão satisfatórias". Melhor momento: os golpes (flash branco, hit-stop de 0,07 s e 0,12 s no crítico, shake de 2 e 4 px). Os inimigos viram silhueta branca no impacto.
- **Pátio:** pior momento foi a **iluminação**: "os feixes de iluminação criados por script são terríveis"; o alvo é a luz do concept do pátio iluminado, com oscilação e atmosfera.
- **Criatura:** a surpresa foi ela virar um bloco antes dos deslocamentos. Depois do reposicionamento e de `BODY_SCALE = 0.75` (altura de ~75 px para ~56 px, perto dos inimigos de 44 a 54 px) a silhueta lê. O 0,75 é escala não inteira, com pixels levemente irregulares.
- **Feedback do primeiro teste humano**, já resolvido nas versões seguintes: estações não clicáveis (só a Arena respondia), goblin andando de ré (arquivos `east` e `west` da arte estão trocados na origem do pipeline) e layout do pátio diferente do concept.
- **Pedidos novos (para a arte):** personagens perto de 96×96 em vez de 48×48 para animações mais ricas; decidir o método de montagem de monstros.

---

## Metrics

| Metric | Value |
|--------|-------|
| Path used | Engine |
| Iterations to playable | 1 (build 1 já jogável); 8 builds no total |
| Prototype duration | 1 sessão |
| Playtesters | 1 interno / 0 externos |
| Feel assessment | Golpes da arena aceitos como satisfatórios; luta encurtada de ~20 s para ~11 s até o resultado. Luz do pátio rejeitada. Criatura: ilegível a 64×64 empilhada, legível com encaixes e escala 0,75 |
| Hypothesis verdict | CONFIRMED (declarado pelo playtester); a parte "luz aceita" vale só para a arena, a luz do pátio foi rejeitada |

---

## Recommendation: PROCEED

A abordagem por peças e o feel de impacto da arena funcionam e foram aprovados por quem jogou. O PROCEED vem com três condições da própria avaliação: (1) refazer a iluminação do pátio com camadas de luz autoradas, (2) decidir a resolução dos personagens (~96×96) junto com a resolução base, (3) adotar montagem modular por encaixes para os monstros. Revisão do diretor criativo (CD-PLAYTEST): ignorada, modo `solo`.

---

## If Proceeding

- **Core tuning values discovered:**
  - Hit-stop 0,07 s (normal) e 0,12 s (crítico); shake 2 px (normal) e 4 px (crítico), 0,18 a 0,2 s; flash branco de ~0,14 s.
  - Criatura: `BODY_SCALE = 0.75`; investida de +20 px (×0,75) em 0,22 s até o impacto.
  - Deslocamentos por peça (px): cabeça (5, −20), braços (15, −3), pernas (1, +16), torso (−3, −10), asas (−10, −9).
  - Espaçamento dos inimigos de 45 px (50 colocava o Brutamontes no trilho). Contorno escuro de 1 px nos inimigos para separar do piso cinza.
  - Luta: esperas por turno de ~0,3 a 0,45 s; ~11 s até o resultado.
- **Assumptions confirmed:** o feel de impacto (flash + hit-stop + shake) pesa o bastante com a arte atual; o ciclo Depósito → Junção → Ressurreição → Arena é legível como fluxo; peças trocáveis aparecem bem no preview em tempo real.
- **Assumptions disproved:**
  - Que peças empilhadas na mesma tela de 64×64 formam uma criatura legível.
  - Que os feixes de luz do build 4 por script servem de iluminação do pátio.
  - Que 640×360 comporta personagens de ~96 px: a placa da arena (320×280) não cabe 4 deles lado a lado.
  - Que os arquivos do goblin `east` e `west` estão corretos (estão trocados).
- **Emergent mechanics:** a criatura montada ser visível na bancada e na mesa dá leitura de progresso ao ciclo; o recolhimento depois da luta (só se ela aconteceu) funcionou como regra.

**Decisões e pedidos de arte para o relatório:**
1. **Montagem de monstros:** modular por encaixes, não 1 asset por combinação (já são 96 combinações com as 10 peças de hoje, cada uma com 4 animações). Cada peça traz pontos de encaixe como dado (pescoço, ombros, quadril, costas) e o motor encaixa filho no pai; gabarito de silhueta com zonas fixas por espaço; 2 ou 3 poses por braço e cabeça; costuras visíveis desenhadas nos encaixes; corpos únicos (chefes) podem ser 1 asset. Não validado: peças de tamanhos muito diferentes.
2. **Resolução:** decidir a base antes de produzir mais arte. Recomendação: 960×540 (escala inteira para 1080p e 4K) com personagens perto de 96 px; alternativa, manter 640×360 e usar 96 px só nos personagens (mistura escalas).
3. **Iluminação do pátio:** camadas de luz autoradas (feixes com queda suave, poças, brilho do cristal e da forja) com o motor animando por mistura aditiva, balanço lento e flicker (`PointLight2D`, partículas de poeira). Alvo: `art-necromancia-corporativa/ARTEFATO/concepts/A4-29/Concept-patio-vazio-com-luz.jpg`.
4. **Pipeline de arte:** corrigir/renomear os arquivos `east`/`west` do goblin na origem.

**Next steps** (`workflow: minimal`):
1. Decidir a resolução base e registrar em `design/art/art-bible.md` (e na cópia do repositório de arte).
2. Registrar a montagem modular de monstros como decisão (ADR crítico ou registro de decisão, conforme `modes.workflow`).
3. Voltar à criação de arte (`/asset` no repositório de arte): luz do pátio, personagens a ~96 px, peças com encaixes e poses.
4. Quando a resolução e a montagem estiverem decididas, `/create-stories` a partir do brief e `/dev-story` na primeira.

---

## If Pivoting

Não se aplica (veredito PROCEED).

---

## If Killing

Não se aplica (veredito PROCEED).

---

## Lessons Learned

- **What assumptions were broken by actually building this?**
  Peças empilhadas não formam silhueta; a escala 96 px não cabe na arena atual; a luz por script não substitui luz autorada; os nomes `east`/`west` da arte estavam trocados.

- **What surprised us that didn't show up in the brainstorm?**
  A criatura virar um bloco ilegível apesar de todas as peças estarem aprovadas isoladamente, e o fato de a decisão de resolução base surgir de um pedido de arte (96 px) e não de uma decisão técnica.

- **What would we test differently next time?**
  Validar a legibilidade da montagem com um gabarito de silhueta antes de aprovar as peças; testar tela de 960×540 e 96 px lado a lado antes de gerar arte; ter mais de um playtester, e jogar no editor em vez de só por captura automática.

---

> *Prototype code location: `prototypes/art-slice-godot/`*
> *This code is throwaway. Never refactor into production.*
