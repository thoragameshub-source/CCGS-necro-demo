# Art Bible: Necromancia Corporativa

> **Status**: Draft
> **Owned By**: art-director
> **Last Updated**: 2026-12-05
> **Art Director Sign-Off (AD-ART-BIBLE)**: SKIPPED 2026-12-05 — solo mode

`/art-bible` writes these nine sections in this order and replaces each
section's `[To be designed]` line as that section is approved. A section still
holding its placeholder is incomplete; a later run fills only those.

## 1. Visual Identity Statement

**Regra visual:** "O pátio é escuro e frio; só o que importa acende."
- Quando dois elementos disputam atenção, o que é acionável, ativo ou perigoso recebe o acento luminoso. O resto fica na base fria.
- Luz é informação, nunca decoração. É a regra 60-30-10 aplicada à leitura: 60% base fria (#12151C #1E2430 #2E3748), 30% meio (#5A4A42 #6E7781 #7A6358), 10% luz com significado.

**P1. A cor diz a função, não o clima** (pilares 2 e 3)
- Ciano/teal (#38BDF8 / #4FD1C5): runas e magia.
- Laranja/âmbar (#F97316 / #FBBF24): forjas e máquinas ativas.
- Vermelho (#DC2626): sangue e alerta. Reservado a isso; nunca decoração e nunca em elementos da Empresa (carimbos, etc.).
- Teste: se uma cor fica bonita num lugar mas pertence a outra função, use a cor da função.

**P2. Silhueta legível, movimento rico** (pilares 2 e 3)
- Pixel art de alto contraste com animações fluidas e detalhadas. O movimento é o principal apelo artístico do jogo.
- Proporções livres, definidas por criatura. A grade de 24 px é a unidade de composição, não um limite de corpo.
- Teste: quando detalhe estático e animação disputam orçamento, invista na animação. A silhueta precisa ler em cinza chapado a 640×360 em cada pose-chave, não só em repouso.
- Teste na arena: a ação (golpe, runa disparando, queda) deve ser identificável só pelo movimento da silhueta.
- Regra de custo: animação rica nas ações de destaque (montagem, ressurreição, golpes, runas); ciclos simples no resto. O MVP estima 90–190 assets com equipe de 4 pessoas em tempo parcial.

**P3. A Empresa é limpa, polida e sem nome; o pátio é sujo e feito à mão** (pilares 1 e 3)
- Tudo que vem da Empresa é ordenado, carimbado, em grade, com marca sem nome, crachá em branco e rádio de madeira e latão com a legenda do coach.
- Teste: se a Empresa precisar parecer ameaçadora, escolha a polidez (ordem, alinhamento, legenda educada), nunca a crueldade explícita. O horror vem do contraste com o pátio.
- Restrições: sem emoji, sem círculos lisos perfeitos, tudo desenhado, upscaling em números inteiros, nunca mostrar os pontos do índice oculto.

## 2. Mood & Atmosphere

Cada estado muda UMA variável dominante (temperatura, contraste ou densidade de luz) para ser identificável em miniatura. Todos obedecem a "só o que importa acende" (P1).

**Pátio (hub de gestão)**
- Emoção: rotina de oficina, ansiedade administrativa contida; o goblin é pequeno demais para o cargo.
- Luz: fria e baixa. Base #12151C/#1E2430, contraste médio-baixo. Calor só nas estações ativas (forja, bancada em uso).
- Adjetivos: úmido, apertado, artesanal, vigiado, pacientemente sujo.
- Energia: baixa a média.
- Elemento-chave: o rádio de madeira e latão com a legenda do coach, único objeto "caloroso" e falsamente amigável (#7A6358 + latão).
- Estação ociosa fica apagada; ativa = acento âmbar + animação. A prontidão lê pela luz.

**Terminal (desktop do computador)**
- Emoção: burocracia calma, conforto falso; "tudo está sob controle".
- Luz: única fonte é o cristal rúnico; ciano/teal sobre painéis escuros. Contraste texto/fundo alto, zero calor.
- Adjetivos: limpo, ordenado, silencioso, polido, impessoal.
- Energia: baixa, estática.
- Elemento-chave: grade alinhada com marca sem nome e crachá em branco (P3); a ordem é o horror.
- Distinção: único estado sem sujeira e sem laranja ambiente. Ao entrar, o pátio some e o enquadramento vira painel.

**Arena (luta automática)**
- Emoção: tensão e expectativa de aposta; o jogador assiste ao que decidiu.
- Luz: maior contraste do jogo. Fundo mais escuro, chão #2E3748, spots frios no ringue; acentos vivos de runa (ciano) e golpe/forja (âmbar). Vermelho só em sangue e alerta.
- Adjetivos: tenso, teatral, brutal-mas-limpo, ritmado, aberto.
- Energia: alta.
- Elemento-chave: gradil circular escuro com a criatura iluminada pelas próprias runas; silhueta mais luminosa que o cenário.

**Balanço de fim do dia**
- Emoção: julgamento educado; alívio ou desconforto discreto. O RH comenta; os pontos ocultos nunca aparecem.
- Luz: neutra-fria, quase de escritório, contraste médio, sem acento quente; superfície do papel mais clara que nos outros estados.
- Adjetivos: formal, sereno, sufocante, cortês, contábil.
- Energia: baixa.
- Elemento-chave: tabela em grade com carimbo da marca sem nome; carimbo nunca vermelho (P1/P3).
- Distinção do terminal: papel/prancheta sobre mesa, sem brilho de cristal.

**Vitória de rodada**
- Emoção: satisfação curta, ganância leve.
- Luz: o âmbar (#FBBF24) cresce por um instante no ringue e no retorno de verba; fundo recua para frio.
- Adjetivos: dourado, rápido, contido, cínico.
- Energia: média-alta, pico curto.
- Elemento-chave: verba subindo + o rádio comentando (animação do rádio).

**Derrota de rodada**
- Emoção: perda sem tragédia (custa a criatura, quase nada de índice); decepção prática.
- Luz: dessaturação do ringue; a luz cai para a base fria por zonas; um único ponto de vermelho no ponto de queda (sangue/alerta, uso permitido).
- Adjetivos: apagado, seco, murmurado, resignado.
- Energia: baixa, queda lenta.
- Elemento-chave: a criatura desmonta em peças (animação) e a luz do ringue se apaga por zonas.

**Regra de distinção:** vitória e derrota diferem por luz (âmbar sobe × luz cai), não por verde/vermelho. Serve também de apoio para daltonismo.

## 3. Shape Language

**Regra de contraste:** criatura = orgânica/quebrada; Empresa e caçador = ortogonal/regular. Quem é "Empresa" lê por reta (sustenta P3 e o pilar 1).

**Filosofia de silhueta (P2, pilar 3)**
- Teste: legível em cinza chapado a 640×360 em cada pose-chave, nunca só em repouso.
- Proporções livres por criatura; a grade de 24 px é unidade de composição, não limite de corpo.
- Cada arquétipo tem UM traço distintivo de forma:
  - **Goblin (jogador):** avental grande demais; silhueta trapezoidal caída, orelhas grandes. Sempre a forma mais "mole" e curvada em cena.
  - **Criaturas montadas:** assimetria por montagem; cada parte vem de um corpo, com emendas e costuras visíveis e volumes empilhados, sem simetria perfeita. Runas aparecem como marcas luminosas nos pontos de junção.
  - **Caçadores:** verticais e angulares, equipamento padronizado, linhas retas (capa, escudo, lança). Leem como "gente em formação".
  - **Objetos da Empresa:** retângulos e grades perfeitos, ângulos retos, repetição, cantos alinhados (caixotes carimbados, crachá em branco, terminal, rádio em bloco). Nenhum círculo liso perfeito.

**Geometria de ambiente**
- Pátio: pedra e ferro na grade de 24 px, com desgaste, desalinho leve e peso. Bancadas largas e baixas.
- Estações distintas pela silhueta de topo: depósito (pilha de caixotes), junção (mesa larga com ganchos/costura), ressurreição (mesa com anel de runas), armamento (rack), alquimia (frascos), forja (fornalha).
- Arena: redonda e gradeada, a única grande curva do jogo; círculo desenhado à mão, não perfeito. Grade em barras verticais repetidas.
- Terminal: moldura de ferro retangular com cristal rúnico; interior em painéis alinhados.

**Gramática de forma da UI** (a UI é a Empresa)
- Retângulos de canto reto ou chanfrado de 1 px, alinhados a 24 px. Sem círculos lisos perfeitos, sem emoji; ícones desenhados em pixel, com silhueta própria.
- Hierarquia por forma:
  - primário: retângulo cheio com borda dupla
  - secundário: só contorno
  - alerta: entalhe ou triângulo no canto (forma, não só cor)
  - runa/mágico: losango ou chanfro, nunca retângulo puro
  - máquina ativa: engrenagem/serrilha desenhada
- Os apps do terminal (Shopping, Relatório, E-mails, Manutenção, Planta) têm ícones de silhueta única.

**Hero × suporte**
- Hero: criatura montada e estação ativa; forma maior, mais irregular, contorno mais claro, com acento.
- Suporte: cenário, caçadores de fundo, UI; formas regulares, baixo contraste, sem acento até ficarem relevantes.
- No máximo UMA forma hero por tela; o resto recua para a base fria (P1).

## 4. Color System

**Paleta primária (60-30-10)**

| Cor | Hex | Papel no mundo |
|---|---|---|
| Base | #12151C, #1E2430, #2E3748 | Vazio e sombra; pedra do pátio e painéis; chão da arena e planos elevados (60%) |
| Meio | #5A4A42, #7A6358 | Madeira, couro e latão do rádio (30%) |
| Meio | #6E7781 | Ferro e metal da Empresa (30%) |
| Ciano/teal | #38BDF8, #4FD1C5 | Runas, magia e cristal |
| Laranja/âmbar | #F97316, #FBBF24 | Forjas, máquinas ativas, moeda e ganho |
| Vermelho | #DC2626 | Só sangue e alerta |
| Off-white (adição aprovada) | #D8DEE9 | Texto e papel no terminal e no balanço |
| Vermelho claro (adição aprovada) | #F87171 | Só texto de alerta e valor negativo (o #DC2626 dá 3,2:1 sobre #1E2430) |

**Cores por tipo (runa e ataque)** — definidas em 2026-12-05

| Tipo | Base | Sombra / brilho | Forma de apoio | Contraste da base sobre #1E2430 |
|---|---|---|---|---|
| Físico | #D8DEE9 | — | quadrado | 11,5:1 |
| Fogo | #F97316 | brilho #FBBF24 (exceção ao laranja de forja) | chama | 5,5:1 |
| Gelo | #7DD3FC | brilho #E0F2FE | cristal | 9,3:1 |
| Sombra | #8B5CF6 | sombra #4B2E9E · brilho #C4B5FD | crescente | 3,7:1 (em texto use #C4B5FD, 8,4:1) |

- Gelo fica mais claro que o ciano de runa (#38BDF8), para não se confundir com "magia genérica".
- Em tritanopia, Gelo e âmbar podem se aproximar: a forma (cristal × moeda/engrenagem) resolve.

**Uso semântico**
- Ciano: mágico/rúnico. Teal: runa estável. Ciano mais claro: runa instável ou ativa (nunca vermelho).
- Âmbar: dinheiro ganho e máquina ligada. Laranja: calor de forja.
- Vermelho: sangue, perigo, erro, alerta crítico. Nunca em carimbos, marca da Empresa ou decoração (P1/P3).
- Meio neutro: objeto sem estado.
- "Demissão recomendada" não usa vermelho: mantém a polidez em cinza-papel.
- Teste P1: cor bonita no lugar da função errada = usar a cor da função.

**Temperatura por área**
- Pátio: base fria dominante; calor só em estações ativas (âmbar/laranja). A madeira #5A4A42 é o único calor passivo.
- Arena: mais fria e escura que o pátio, com maior contraste; ciano (runas) e âmbar (golpes/forja) em explosões; vermelho só em sangue/queda.
- Terminal: frio puro; ciano é a luz; sem laranja ambiente; âmbar só em ganho de dinheiro.
- Balanço: neutro-frio, papel claro; sem acento quente e sem vermelho.
- Transição de estado = mudança de temperatura/brilho (Seção 2), nunca de matiz fora do semântico.

**Paleta de UI e divergência do mundo**
- Mesma família de matizes (a UI é a Empresa), mas mais limpa: painéis #1E2430/#2E3748, bordas #6E7781, texto #D8DEE9 ou ciano claro.
- Diverge do mundo: sem sujeira, ruído ou dither nos painéis; sem madeira e sem calor passivo.
- Âmbar na UI significa SÓ valor/dinheiro ou ação ativa. Vermelho na UI só para alerta e saldo negativo, sempre com ícone.

**Apoios para daltonismo (nada depende só de cor)**
- Ciano/teal (runa/magia): losango ou chanfro + brilho pulsante lento; som agudo cristalino na ação rúnica.
- Laranja/âmbar (máquina ativa/ganho): ícone de engrenagem ou moeda + animação de movimento (pistão, chama oscilante); som de motor ou moeda.
- Vermelho (sangue/alerta): triângulo de alerta com entalhe + shake ou piscada de 2 frames; sinal sonoro curto e distinto.
- Luminância: âmbar mais claro, ciano médio, vermelho mais escuro.
- Vitória/derrota diferem por luz e forma da animação, não por verde/vermelho. Estação ociosa × ativa difere por animação e brilho, não só por matiz.
- **Pendência:** checar a diferença de luminância em simulador (protanopia, deuteranopia, tritanopia) antes de travar a paleta.

## 5. Character Design Direction

[To be designed] — the player character's visual archetype, how players tell
enemies, NPCs and allies apart at a glance, expression and pose style, and how
much detail survives at game camera distance (LOD philosophy).

## 6. Environment Design Language

[To be designed] — architectural style and its tie to the world's culture,
texture philosophy (painted, PBR or stylised, and why), prop density rules per
area type, and environmental storytelling guidelines.

## 7. UI/HUD Visual Direction

[To be designed] — diegetic versus screen-space HUD, typography (personality,
weight, size hierarchy, minimum readable size), iconography style, UI animation
feel, and any art-direction versus readability conflict and how it was decided.

## 8. Asset Standards

[To be designed] — file formats, naming convention, texture resolution tiers,
LOD levels, export settings, and the engine's hard limits (poly budgets per
asset category, texture memory, material slots). Where an art preference and a
technical limit disagree, record both and the trade-off chosen.

## 9. Reference Direction

[To be designed] — 3–5 references (games, films, art styles or artists). For
each: the specific element to take from it, and what to avoid so the result
does not read as a copy.
