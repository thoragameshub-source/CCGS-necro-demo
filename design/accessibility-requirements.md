# Accessibility Requirements

> **Status**: In Review
> **Author**: user + ux-designer
> **Last Updated**: 2026-12-05
> **Accessibility Tier Target**: Basic + 3 extras (demo web)
> **Template**: Accessibility Requirements

## Accessibility Tier Definition

**Target Tier**: Basic + 3 extras (demo web)

**Justificativa:** jogo de gestão por cliques e toques, com texto de decisão (e-mails, preços, motivos) e quase nenhuma ação em tempo real. Isso elimina as barreiras motoras mais graves, mas deixa as visuais e cognitivas: texto pequeno, informação só por cor e botão pequeno no celular. O Basic cobre todas elas e as specs já o cumprem em grande parte. Standard cobraria remapeamento de teclas (o teclado é só atalho) e modo para daltonismo (a art bible não existe) sem benefício claro para uma demo cujo objetivo é medir tração. Comprehensive é inviável no canvas web do Godot sem leitor de tela nativo. O nível será revisto quando a demo virar o jogo completo.

**No escopo (além do piso do Basic):**
- Movimento reduzido: o pulso do botão Começar respeita `prefers-reduced-motion`, e nenhuma animação obrigatória bloqueia a entrada.
- Alvos de toque de 40×40 lógicos (P2), com 4 px entre eles.
- Confirmação sem pressa: nenhum aviso com informação de decisão some sozinho em menos de 5 s. Os avisos informativos de 2 s (tela cheia, link copiado) não carregam decisão.

**Fora do escopo na demo** (vão para Known Intentional Limitations):
- Volume independente de música, efeitos e voz: só há o mudo.
- Leitor de tela e legendas: o canvas não expõe os menus e não há voz.
- Daltonismo e alto contraste: dependem da art bible.
- Remapeamento de teclas: os atalhos são de conveniência, e toda ação tem botão.

**Padrões externos de referência:** WCAG 2.1 AA para contraste (4,5:1) e alvo de toque (referência, não conformidade formal).

---

## Visual Accessibility

| Recurso | Nível | Escopo | Status | Notas |
|---|---|---|---|---|
| Tamanho mínimo de texto | Basic | Todas as telas | Especificado | Texto de decisão em 12 px lógicos (≈ 13 CSS px a 390 px de altura, ≈ 11 a 340 px). 8 px só em rótulos que não bloqueiam decisão (P3). A tela inteira escala junto com a janela (P1). |
| Contraste de texto | Basic | Todas as telas | Pendente | Mínimo 4,5:1, definido nos specs, mas as cores só existem com a art bible. Verificar com medidor automático nos valores finais. |
| Informação só por cor | Basic | Todas as telas | Especificado | Auditoria abaixo. |
| Fotossensibilidade | Basic | Arena e compras | Pendente | Ver abaixo. |
| Movimento reduzido | Extra | Todas as telas | Especificado | `prefers-reduced-motion` desliga tremor, brilho e pulso nos specs de terminal, estações, Arena e tela inicial. Nenhuma animação é obrigatória. |
| Alvos de toque | Extra | Todas as telas | Especificado | 40×40 lógicos com 4 px entre eles (P2). A 340 px de altura medem ≈ 37 CSS px, abaixo da meta de 44. |
| Modo para daltonismo | Standard | n/a | Fora da demo | Depende da paleta da art bible. A auditoria de cor garante o backup sem cor. |
| Ajuste de tamanho de texto e de interface | Standard | n/a | Fora da demo | Só a escala pela janela (P1). |
| Alto contraste | Comprehensive | n/a | Fora da demo | |
| Brilho e gama | Basic | n/a | Fora da demo | Na web o brilho é do aparelho. |
| Legendas | Basic | Rádio Coach | Especificado | Legenda do coach no pátio (`hud.md`) e na Arena, estado Resolvida (`arena.md`); ver Auditory. Sons de efeito sem informação exclusiva. |

### Fotossensibilidade (pendente)

1. **Aviso:** uma linha na tela inicial, junto do aviso de privacidade, dizendo que o jogo tem efeitos de luz rápidos. Hoje a tela inicial não tem essa linha (pendência para `tela-inicial.md`).
2. **Auditoria:** nenhuma sequência pode passar de 3 piscadas por segundo acima do limite de luminância. Risco: a Arena a 4× de velocidade, com um brilho por golpe. Regra a verificar: o brilho por golpe é limitado a 3 por segundo, independentemente da velocidade (pendência para `arena.md`). A compra pisca uma vez (~150 ms), dentro do limite.

### Color-as-Only-Indicator Audit

| Onde | Sinal de cor | O que comunica | Backup sem cor | Status |
|---|---|---|---|---|
| Arena, números flutuantes | dourado, verde, cinza, vermelho | dano, eficaz, fraco, revide | prefixo ▲ ▼ − + | Especificado |
| Arena, resultado | verde ou vermelho | vitória ou derrota | ícone e texto | Especificado |
| Arena, velocidade | cor de destaque | velocidade ativa | contorno e negrito | Especificado |
| Dossiê e Arena, eficácia | cor | eficaz, fraco | ícone e texto | Especificado |
| Terminal, luz de verba | cor | verba "inconclusiva" | texto | Especificado |
| Terminal, e-mail não lido | ponto vermelho | mensagem nova | negrito e "●" | Especificado |
| Planta, destino válido | cor | onde soltar | contorno e ícone | Especificado |
| Manutenção, nível comprado | cor | já comprado | ✓ | Especificado |
| Estações, encaixe selecionado | cor | seleção | contorno | Especificado |
| Barra de Vida (P14) | cor | vida | valor "atual/máx" | Especificado |

---

## Motor Accessibility

| Recurso | Nível | Escopo | Status | Notas |
|---|---|---|---|---|
| Alvos de toque | Extra | Todas as telas | Especificado | 40×40 lógicos com 4 px entre eles (P2); Pular da Arena separado dos controles de velocidade por 8 px ou mais (P10). |
| Confirmação sem pressa | Extra | Comprar, Melhorar, Resposta de e-mail, Equipar, Fabricar, Pular | Especificado | O segundo toque "Confirmar?" dura 5 s (P2 e specs de terminal, estações e Arena). Com mouse e teclado a ação é direta. |
| Uma mão | Basic | Todas as telas | Especificado | Toda ação é toque simples de um dedo. Nenhuma ação exige dois dedos nem entradas simultâneas. |
| Segurar para agir | Standard | n/a | Não se aplica | Nenhum controle exige segurar. |
| Entrada rápida | Standard | n/a | Não se aplica | Nenhuma ação exige mais de 3 toques por segundo; poções e velocidade são toques isolados. |
| Arrastar | Standard | Planta | Especificado | A Planta arrasta com mouse e tem alternativa de dois toques (P11); nada exige arrastar. |
| Janela de tempo ajustável | Standard | Minigame (P9) | Fora da demo | O único gesto cronometrado é o minigame de toque único (até 3 s). Mitigação: Pular está sempre visível e dá "normal" sem perda de material, o N3 é automático e a chave `minigames` o desliga. |
| Remapeamento de teclas | Standard | n/a | Fora da demo | O teclado é atalho; toda ação tem botão equivalente (P2). |
| Troca de método de entrada | Standard | PC | Especificado | Toque, mouse e teclado funcionam ao mesmo tempo, sem trocar de modo. As dicas de teclado só aparecem com ponteiro fino. |
| Gamepad, mira assistida, plataforma | Standard | n/a | Não se aplica | Sem gamepad (`Gamepad Support: None`), sem mira e sem plataforma. |
| Reposicionar a interface | Comprehensive | n/a | Fora da demo | |

O OQ 2 do terminal (travar o clique duplo, por exemplo 150 ms) continua aberto.

---

## Cognitive Accessibility

| Recurso | Nível | Escopo | Status | Notas |
|---|---|---|---|---|
| Pausa em qualquer estado | Basic | Todos os estados | Especificado, com exceção | A Arena pausa a qualquer momento (botão e Espaço) e pausa sozinha em retrato ou com a aba em segundo plano. Terminal, Pátio e estações não têm tempo correndo, então não precisam de pausa. Exceção: o minigame (até 3 s) não tem pausa; ao voltar de retrato ou aba ele reinicia, e Pular está sempre visível e dá "normal" sem perda. |
| Sem pressão de tempo | Extra | Terminal e estações | Especificado | O terminal não consome tempo do expediente, e o jogador decide no próprio ritmo. A luta é determinística e não depende de reflexo: uma poção lançada em qualquer momento do turno entra no início do próximo. |
| Tempo para ler | Extra | Avisos e confirmações | Parcial | Confirmação "Confirmar?": 5 s. Avisos puramente informativos de 2 s ("Tela cheia indisponível", "Link copiado") não carregam decisão. Os recados da Empresa duram pelo menos 6 s, o RH 8 s, e "Cota cumprida" fica até o jogador abrir o terminal (`hud.md`). Pendência: confirmar que o resultado do minigame (~600 ms) fica também em texto fixo na tela da estação. |
| Motivo de recusa por escrito | Extra | Botões desabilitados | Especificado | Todo botão desabilitado mostra o motivo em texto (P7), por exemplo "pausada" ou "limite de lançamentos". |
| Objetivo sempre à vista | Standard | HUD e Balanço | Especificado | Cota, meta, verba e rodada ficam na faixa de cima da HUD do pátio e na barra de estado (P5) nas outras telas (`hud.md`). |
| Ajuda recuperável (tutorial persistente) | Standard | Todo o jogo | Pendente | Nenhum spec define tutorial ou ajuda. Se a demo tiver dicas na primeira visita, precisam poder ser lidas de novo. |
| Opções de dificuldade | Standard | n/a | Fora da demo | A dificuldade é fixa pelo `config.js`. Mitigação: velocidade 1x e Pular na Arena. |
| Carga cognitiva por sistema | Comprehensive | n/a | Fora da demo | Revisar a Planta e a Arena (muitos controles) na pré-produção. |
| Ajudas de navegação | Standard | n/a | Não se aplica | O Pátio é de toque direto e o Voltar está sempre na barra de status (P5). |

**Pendências para os specs:** se houver tutorial, uma forma de relê-lo. O toast com pelo menos 5 s (gap 4) e a HUD com a cota à vista (gap 6) estão especificados em `hud.md`.

---

## Auditory Accessibility

| Recurso | Nível | Escopo | Status | Notas |
|---|---|---|---|---|
| Legendas das falas | Basic | Rádio Coach | Especificado | Abertura do dia: faixa de baixo da HUD do pátio, pelo menos 5 s (`hud.md`). Vitória e derrota: linha "Coach:" da Resolvida, fixa até o Coletar (`arena.md`, AC 24). A voz é opcional (Sound Standards). |
| Volume independente | Basic | Música, efeitos, voz | Fora da demo | Só há o mudo (P16, na tela inicial). Desvio do Basic, registrado em Known Intentional Limitations. |
| Som nunca é o único sinal | Basic | Todo o jogo | Especificado | Regra dos Sound Standards: texto e ícone sempre acompanham. Auditoria abaixo. |
| Legendas de efeitos | Comprehensive | n/a | Fora da demo | Dispensadas porque nenhum efeito carrega informação exclusiva. |
| Áudio mono, indicador de direção, aparelho auditivo | Comprehensive e Standard | n/a | Não se aplica | Não há áudio espacial nem sons fora da tela; sem música obrigatória; os sons são curtos e o texto repete o estado. |

**Legenda do coach:** especificada no pátio e na Arena. Falta só a decisão sobre a voz (OQ 10).

### Gameplay-Critical SFX Audit

| Som | O que comunica | Backup visual | Legenda necessária | Status |
|---|---|---|---|---|
| Confirmação (compra, equipar, fabricar, montar, reanimar) | ação aceita | estoque e verba mudam no mesmo quadro; item pisca | Não | Especificado |
| Recusa | ação recusada | texto do motivo (P7) e tremor | Não | Especificado |
| E-mail novo | mensagem chegou | ícone com "●" e negrito | Não | Especificado |
| Encaixe | peça no lugar | a criatura se redesenha | Não | Especificado |
| Golpe, abate | resultado de cada turno | números com prefixo (▲ ▼ − +), log de uma linha, barra de Vida | Não | Especificado |
| Vitória e derrota | fim da luta | ícone e texto "VITÓRIA" ou "DERROTA" | Não | Especificado |
| Rádio Coach (voz) | dica ou comentário | legenda em texto | Sim | Especificado |

---

## Platform Accessibility API Integration

| Plataforma | API ou padrão | Recursos planejados | Status | Notas |
|---|---|---|---|---|
| Web (navegador, alvo da demo) | Preferências do navegador (`prefers-reduced-motion`) e foco de teclado | Respeitar `prefers-reduced-motion` (já nos specs); contorno de foco de 2 px; Tab, Enter, Espaço e Esc em todas as telas | Especificado | `touch-action: none` no canvas, sem zoom por duplo toque (P2). |
| Web, leitor de tela | AccessKit (Godot 4.5+) sobre nós `Control` | Nenhum na demo | NOT SOURCEABLE | `docs/engine-reference/godot/` cobre AccessKit nos nós `Control` mas não diz se a exportação Web o expõe ao leitor de tela. Verificar no spike com o Godot 4.7.2. Fora do nível comprometido (Basic). |
| iOS (Safari) e Android (Chrome) | VoiceOver e TalkBack | Nenhum na demo | Fora da demo | A demo roda no navegador do celular; o canvas não é lido por VoiceOver nem TalkBack sem o item acima. |
| PC (leitor de tela) | NVDA, JAWS, Narrator | Nenhum na demo | Fora da demo | Vale reavaliar no jogo completo para PC (Godot com AccessKit). |
| Xbox, PlayStation 5, Steam | XAG, Sony, Steam Input | Nenhum | Não se aplica | Fora do escopo da demo. O jogo completo (PC e/ou app) deve revisar a conformidade ao escolher a loja. |

---

## Per-Feature Accessibility Matrix

| Sistema | Visual | Motor | Cognitivo | Auditivo | Tratado | Notas |
|---|---|---|---|---|---|---|
| Terminal (`terminal`) | Texto de decisão em 12 px; luz de verba, e-mail não lido e nível comprado com texto ou marca, nunca só cor | Alvos de 40 px; "Confirmar?" de 5 s em Comprar, Melhorar e resposta de e-mail; Planta com alternativa de dois toques | Sem tempo correndo; recusas com motivo por escrito (P7) | Confirmação, recusa e e-mail novo têm backup visual | Sim | O Depósito ainda não tem tela (OQ 11 do terminal). |
| Estações: Junção e Ressurreição (`estacoes`, `criatura`) | Eficácia com ícone e texto; encaixe selecionado com contorno | Minigame de toque único (P9) com Pular de 40 px | Minigame cronometrado (3 s), sem pausa, reinicia ao voltar; Pular dá "normal" sem perda | Encaixe e confirmação têm backup visual | Sim, com exceção | Janela de tempo não é ajustável (fora da demo). |
| Estações: Armamento e Alquimia (`armamento`, `alquimia`) | Eficácia em ícone e texto | Equipar e Fabricar com "Confirmar?" de 5 s; Montar e Reanimar agem no 1º toque | Recusa com motivo em texto | Confirmação e recusa têm backup visual | Sim | |
| Forja (`forja`) | Sem spec de UX | Sem spec de UX | Sem spec de UX | Sem spec de UX | Não | Candidata a corte; se ficar, precisa de spec de UX com a mesma matriz. |
| Arena (`arena`, `inimigos`) | Números com prefixo ▲ ▼ − +; barra de Vida com valor numérico; brilho por golpe ainda sem limite a 3 por segundo | Pausa, velocidade e poções de 40 px; Pular separado por 8 px e com "Confirmar?" de 5 s | Pausa a qualquer momento e automática em retrato; luta determinística, sem reflexo | Golpe, abate, vitória e derrota têm backup visual; legenda do coach na Resolvida | Parcial | Pendência: limite de piscadas. |
| Criatura e inimigos (`criatura`, `inimigos`) | Aparecem no dossiê, nas estações e na Arena; a eficácia usa ícone e texto | n/a | O cartão de inimigo se repete em 3 telas (gap 8 dos padrões) | n/a | Sim, via as telas que os mostram | Sem tela própria. |
| Tela inicial | Aviso de privacidade em 12 px; toggles com estado em texto; aviso de fotossensibilidade ainda ausente | Só o botão Começar inicia; ações gated agem no `pointerup` | Sem tempo; a escolha de dados fica à vista | Sem som antes do 1º toque | Parcial | Falta a linha de aviso de fotossensibilidade. |
| Pré-wishlist | Estado "já aberto" em texto; recolhida em uma linha | Abre a aba no `pointerup`; fallback com "Copiar link" | Texto de uso do e-mail visível antes do clique | n/a | Sim | Aba descartada no celular perde o jogo (OQ 9). |

**Pendências que a matriz torna visíveis:**
- Forja sem spec de UX.
- Limite de 3 piscadas por segundo na Arena.
- Aviso de fotossensibilidade na tela inicial.

---

## Accessibility Test Plan

Cada teste produz screenshot ou nota em `production/qa/evidence/`.

| Recurso | Método | Casos | Critério de aprovação | Responsável | Status |
|---|---|---|---|---|---|
| Contraste de texto | Automático: medidor de contraste nas capturas | Todo texto sobre fundo, em todas as telas e estados | Texto de 12 px ≥ 4,5:1 | ux-designer | Bloqueado (art bible) |
| Informação só por cor | Manual: capturas em escala de cinza | As 10 linhas da auditoria de cor | Cada sinal continua legível sem cor | ux-designer | Não iniciado |
| Movimento reduzido | Manual: emular `prefers-reduced-motion` no navegador | Botão Começar, compra recusada, luz de verba, golpes da Arena | Sem tremor, brilho ou pulso; os textos permanecem | qa-tester | Não iniciado |
| Fotossensibilidade | Manual: gravar a Arena a 4× e contar quadros | Sequência de golpes seguidos a 4× | No máximo 3 brilhos por segundo | qa-tester | Não iniciado |
| Aviso de fotossensibilidade | Manual | Tela inicial | A linha de aviso aparece junto do aviso de privacidade | qa-tester | Não iniciado |
| Alvos de toque | Manual em aparelho e emulação em 844×390 e 844×340 | Todos os controles de cada tela | ≥ 40×40 lógicos, 4 px entre eles; Pular a 8 px ou mais dos controles de velocidade | qa-tester | Não iniciado |
| "Confirmar?" de 5 s | Manual com toque | Comprar, Melhorar, Resposta de e-mail, Equipar, Fabricar, Pular | O 2º toque aos 4 s confirma; aos 5,5 s o botão já voltou ao normal | qa-tester | Não iniciado |
| Só toque, uma mão | Manual no celular, sem teclado | Terminal, estações, Arena, tela inicial e pré-wishlist | Dia 1 completo com um dedo; nenhuma ação exige dois dedos ou gesto | qa-tester | Não iniciado |
| Só teclado | Manual | Mesmo percurso, sem mouse | Dia 1 completo; a ordem de Tab segue cada spec | qa-tester | Não iniciado |
| Pausa e retomada | Manual | Pausa na Arena; girar para retrato; aba em segundo plano; minigame ao voltar | Arena pausa e não anda sozinha; minigame reinicia | qa-tester | Não iniciado |
| Tempo para ler | Revisão dos specs | Lista de avisos que somem sozinhos | Nenhum aviso com informação de decisão some em menos de 5 s | ux-designer | Pendente (toast) |
| Jogável sem som | Manual com o mudo ligado | Dia 1 completo | Nenhuma informação se perde; legenda do coach visível | qa-tester | Não iniciado |
| Leitor de tela na web | Manual no spike com Godot 4.7.2 | Menus, se o recurso estiver disponível | Não exigido; resultado documentado | ux-designer | Não iniciado |

---

## Known Intentional Limitations

Cada entrada é um risco assumido para a demo.

| Recurso | Nível exigido | Por que não entra | Risco | Mitigação |
|---|---|---|---|---|
| Volume independente (música, efeitos, voz) | Basic | A demo tem só o mudo; não há música obrigatória e a voz é opcional | Jogador sensível a som alto ou a um canal específico só consegue calar tudo | Mudo sempre alcançável; nenhum som é o único sinal; sem música obrigatória |
| Leitor de tela (web e celular) | Comprehensive | O canvas do Godot na web não expõe os menus; suporte a web na exportação não está na referência do motor (NOT SOURCEABLE) | Jogador cego não consegue jogar a demo | Verificar no spike com o Godot 4.7.2; reavaliar no jogo completo para PC |
| Modo para daltonismo | Standard | Depende da paleta da art bible, que ainda não existe | Menor para a demo: nenhuma informação depende só de cor (auditoria de 10 linhas) | Backup sem cor em todos os sinais; testar com simulador quando a paleta existir |
| Alto contraste | Comprehensive | Mesmo motivo; sem paleta definida | Baixa visão pode ter dificuldade com a paleta escura | Contraste mínimo de 4,5:1 exigido nas cores finais |
| Texto e interface ajustáveis | Standard | A escala vem da janela (P1); não há opção de tamanho | Texto de 12 px lógicos mede ≈ 11 CSS px a 340 px de altura, abaixo do confortável para baixa visão | O jogador pode usar tela cheia ou o zoom do navegador; revisar o mínimo de 12 px na art bible |
| Alvos abaixo de 44 CSS px | Extra | A 340 px de altura o alvo de 40 lógicos mede ≈ 37 CSS px | Toque errado em quem tem tremor ou dedos grandes | "Confirmar?" de 5 s nas ações caras; OQ do P2 sobre subir o alvo mínimo para 44 lógicos |
| Remapeamento de teclas | Standard | O teclado é só atalho e toda ação tem botão | Jogador que só usa teclado não remapeia | Atalhos simples (Enter, Espaço, Esc, M, F, 1–3, ←/→) |
| Janela de tempo ajustável do minigame | Standard | Mecânica fixa de 3 s | Dificuldade para quem toca devagar | Pular sempre visível e dá "normal" sem perda; N3 automático; chave `minigames` |
| Opções de dificuldade | Standard | Dificuldade fixa na demo | Jogador pode travar na Arena | Velocidade 1×, Pular, luta determinística sem reflexo |
| Legenda dos efeitos sonoros | Comprehensive | Nenhum efeito carrega informação exclusiva | Nenhum identificado | Auditoria de sons mostra backup visual em todos |
| Brilho e gama | Basic | Na web o brilho é do aparelho | Nenhum específico da demo | Controle do próprio aparelho |

---

## Audit History

| Data | Auditor | Tipo | Escopo | Resumo dos achados | Status |
|---|---|---|---|---|---|
| 2026-12-05 | ux-review (skill) | Revisão de spec | Tela inicial e pré-wishlist | Acessibilidade NOT ASSESSED por falta de nível; bloqueios de gesto de toque, telemetria e fallback corrigidos | Fechada; nível definido nesta data |

Nenhuma auditoria externa foi feita.

---

## External Resources

| Recurso | URL | Relevância |
|---|---|---|
| WCAG 2.1 (contraste 1.4.3, tamanho de alvo 2.5.5) | https://www.w3.org/TR/WCAG21/ | Referência para o contraste de 4,5:1 e para o tamanho do alvo de toque |
| Padrão Harding (fotossensibilidade) | a confirmar | Limite de 3 piscadas por segundo na auditoria da Arena. A fonte primária não foi consultada; confirmar a URL antes de citar |
| Referência de acessibilidade do Godot | `docs/engine-reference/godot/current-best-practices.md` | AccessKit nos nós `Control`; não cobre a exportação Web |
| Biblioteca de padrões | `design/ux/interaction-patterns.md` | P2, P3, P13 e P16 são a base das regras de toque, texto e toggle |

---

## Open Questions

| # | Pergunta | Dono | Resolver até |
|---|---|---|---|
| 1 | O AccessKit do Godot funciona na exportação Web e expõe os menus a leitor de tela? | Spike | Spike com o Godot 4.7.2 |
| 2 | Contraste e daltonismo dependem da paleta: validar com o medidor e o simulador quando a art bible existir | Art | Pré-produção |
| 3 | Subir o alvo mínimo de 40 para 44 lógicos, para chegar a ≈ 41 CSS px a 340 px de altura? | UX | Teste com jogadores |
| 4 | Haverá tutorial ou dicas na primeira visita? Se sim, como relê-los | UX | Antes do spec do Balanço |
| 5 | A Forja fica na demo? Se ficar, precisa de spec de UX com a mesma matriz | Brief | Antes de cortar |
| 6 | ~~Mostrar a legenda do Rádio Coach como texto fixo na Arena (estado Resolvida)~~ Resolvida: linha "Coach:" e AC 24 em `design/ux/arena.md`; abertura na faixa de baixo de `design/ux/hud.md` | UX | Resolvida |
| 7 | Limitar o brilho por golpe da Arena a 3 por segundo, independente da velocidade, e medir a 4× | UX + dev | Spike |
| 8 | ~~Adicionar o aviso de fotossensibilidade à tela inicial~~ Resolvida: aviso e AC 18 em `design/ux/tela-inicial.md` | UX | Resolvida |
| 9 | ~~Toast com tempo mínimo de 5 s (gap 4) e HUD com a cota à vista (gap 6)~~ Resolvida: fila de recados e faixa de cima em `design/ux/hud.md` | UX | Resolvida |
| 10 | Voz do Rádio Coach: haverá áudio? Se não, a legenda vira só texto | Áudio + brief | Pré-produção |
