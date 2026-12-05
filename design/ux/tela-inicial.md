# UX Spec: Tela inicial

> **Status**: In Review
> **Author**: user + ux-designer
> **Last Updated**: 2026-12-05
> **Journey Phase(s)**: Entrada: abrir a demo, liberar o som e começar o expediente
> **Platform Target**: Web (desktop e celular em paisagem); toque e mouse iguais, teclado como atalho
> **Template**: UX Spec

---

## Purpose & Player Need

É a primeira coisa que o jogador vê. Cumpre três funções num só toque: mostrar o jogo, liberar o som (o navegador só permite áudio depois de um gesto) e informar sobre a coleta de dados antes de começar.

- **Necessidade:** entender em 5 segundos o que é o jogo e como começar, sem ler nada longo, e saber o que acontece com seus dados.
- **Falha da tela:** o jogador não percebe que precisa tocar, o som nunca liga, o aviso é ignorado ou assusta, ou a tela atrasa o primeiro clique (o brief mede "chegam ao primeiro clique" em 90% das sessões de celular).

---

## Player Context on Arrival

- Chega de um link (domínio próprio ou espelho no itch.io), sem conhecer o jogo. Provavelmente em celular; se estiver em retrato, vê antes o aviso "gire o celular" (P4).
- O jogo já carregou quando a tela aparece; esta tela não tem estado de espera próprio.
- Sem save no MVP: sempre começa do Dia 1.

---

## Navigation Position

- Raiz do jogo: Tela inicial → Pátio (Dia 1). Nada vem antes, salvo o carregamento do navegador e o aviso de retrato (P4).
- Profundidade: 1 nível; o aviso de privacidade abre por cima, sem sair da tela.
- Ao fim dos 5 dias (Resultados), o jogador pode voltar a esta tela para recomeçar.

---

## Entry & Exit Points

| Entrada | Origem | Dado levado |
|---|---|---|
| Abrir o link da demo | URL (domínio próprio ou espelho) | nenhum |
| Recomeçar depois dos 5 dias | Tela de Resultados | nenhum (sem save) |

| Saída | Destino | Condição |
|---|---|---|
| Começar (toque, clique, Enter ou Espaço) | Pátio, Dia 1 | sempre; libera o áudio e grava a escolha de enviar ou não dados de uso |
| Link da política | Aviso por cima, ou página externa | sempre; a tela inicial continua por baixo |

---

## Layout Specification

### ASCII Wireframe

Esta tela não usa a moldura P5 (não tem verba, rodada nem Voltar).

```text
TELA INICIAL (640×360)
│                                       [Tela cheia] [Som: ligado] │ y 8–48
│                                                                  │
│                  ◆  NECROMANCIA CORPORATIVA                      │ y ~56–84 (20 px)
│                  A Empresa está ouvindo.                         │ y ~92–108 (12 px)
│                                                                  │
│                  (goblin)          (criatura)                    │ y ~120–208
│                                                                  │
│                  ┌──────────────────────────┐                    │
│                  │   TOQUE PARA COMEÇAR     │  (40 px de altura) │ y 220–260
│                  └──────────────────────────┘                    │
│   Dados de uso anônimos (dia, vitórias, tempo) ajudam a melhorar │ y 272–300 (12 px,
│   a demo. Sem nome nem e-mail.        [Política de privacidade]  │  2 linhas)
│   [x] Enviar dados de uso       Contém efeitos de luz rápidos.   │ y 304–344
│                                       Enter começa · M muda o som│ 8 px, só no desktop
```

### Layout Zones

- **Topo direito (8 a 48 px):** Tela cheia (só onde `requestFullscreen` existe; no iPhone Safari não aparece) e Som (mudo). Ambos 40×40, separados por 4 px, com ícone + texto curto ("Som: ligado").
- **Identidade (56 a 210 px):** marca (diamante da Empresa), título em 20 px, a frase em 12 px, e o goblin com a criatura em pixel art (reaproveita a arte do protótipo).
- **Ação (220 a 260 px):** botão "TOQUE PARA COMEÇAR" (40 px de altura, 240 px de largura). Em desktop o rótulo muda para "CLIQUE OU ENTER PARA COMEÇAR".
- **Privacidade (264 a 344 px):** aviso curto (y 272–300), link da política à direita (x ≥ 400, y 264–304, 4 px abaixo do Começar) e a caixa "Enviar dados de uso" à esquerda (x ≤ 320, y 304–344), ligada por padrão. À direita da caixa (x 336–624, y 312–336) fica o aviso de fotossensibilidade, "Contém efeitos de luz rápidos." (12 px, uma linha, não interativo). Link, caixa e aviso não se sobrepõem.
- **Dica de teclado (8 px):** só no desktop (ponteiro fino); some em toque.
- **Decisões:** o aviso de privacidade é um rascunho de texto, e a versão final precisa de revisão jurídica; o botão Começar libera o áudio e **não** entra em tela cheia (só o botão Tela cheia faz isso, sem forçar, como no P4).

### Component Inventory

| Componente | Padrão | Nota |
|---|---|---|
| Botão Começar | P2, P5 | 40 px de altura, único destaque |
| Toggle Som | P16 | ícone + texto "Som: ligado/desligado"; atalho M |
| Botão Tela cheia | P2 | só onde `requestFullscreen` existe |
| Toggle Enviar dados de uso | P16 | ligado por padrão, antes de Começar |
| Link da política | P2 | 40 px de altura; abre o aviso por cima (P13) |
| Aviso de privacidade | P3 | 12 px, 2 linhas, até 60 caracteres por linha |

### Information Hierarchy

1. Começar (único destaque).
2. Título e a frase.
3. O aviso e o toggle de dados.
4. Som e Tela cheia.

---

## States & Variants

| Estado | Comportamento |
|---|---|
| Padrão (1ª visita) | Começar habilitado e com foco; "Enviar dados de uso" ligado; "Som: ligado". O áudio do navegador ainda está bloqueado e nada toca. |
| Áudio liberado | O 1º toque ou tecla em qualquer controle desta tela libera o áudio (inclusive tocar em Som). Não há aviso visual. |
| Som desligado | Ícone riscado e o texto "Som: desligado"; nada toca. A escolha persiste na sessão (também depois de recomeçar). |
| Dados desligado | A caixa fica desmarcada e nenhuma telemetria é enviada na sessão, nem o evento de início. Começar funciona igual. A escolha persiste na sessão. |
| Tela cheia indisponível (iPhone Safari) | O botão não aparece; Som ocupa o canto direito. |
| Tela cheia ativa | O botão vira "Sair da tela cheia". |
| Tela cheia recusada pelo navegador | O botão mostra "Tela cheia indisponível" por 2 s e volta ao normal; nada mais muda. |
| Política aberta | Modal informativo por cima (P13, com um único botão Fechar): resumo do que se coleta e um link para a página completa, que abre em outra aba. Esc ou Fechar voltam. A tela inicial fica por baixo, sem mudar. |
| Retrato | O aviso "gire o celular" (P4) cobre tudo; Começar não responde até girar. |
| Desktop (ponteiro fino) | Rótulo "CLIQUE OU ENTER PARA COMEÇAR" e a linha de dicas de teclado; em toque o rótulo é "TOQUE PARA COMEÇAR" e sem dicas. |
| Recomeço (vindo de Resultados) | Mesma tela, com as escolhas de som e dados da sessão. |
| Começar em repouso | Pulsa devagar (~1 Hz) para chamar o olhar; fixo com `prefers-reduced-motion`. |

**Carregamento e erro:** não há carregamento (o jogo já carregou) nem erro de sistema. Falhas de áudio ou de telemetria são silenciosas; a tela cheia recusada mostra o aviso de 2 s acima.

---

## Interaction Map

Convenção: ação no `pointerdown` (P2), exceto liberar o áudio, a tela cheia e o Começar em toque, que agem no `pointerup` (exceção do P2: o navegador só aceita esses gestos aí). **Só o botão Começar inicia o jogo.** Tocar numa área vazia não faz nada, para o jogador mexer nos toggles e ler o aviso sem começar por engano (no protótipo atual qualquer clique iniciava).

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Começar | Inicia | Enter ou Espaço (com o foco no botão) | Libera o áudio, aplica a escolha de dados e vai ao Pátio do Dia 1 | Som de confirmação (se ligado); troca instantânea |
| Enviar dados de uso | Alterna | Espaço ou Enter (com foco) | Liga ou desliga a telemetria da sessão | Caixa marcada ou vazia, mais o texto "ligado" ou "desligado" |
| Política de privacidade | Abre o modal | Enter (com foco) | Mostra o resumo e o link externo | Modal por cima (P13) |
| Fechar (no modal) | Fecha | Esc ou Enter | Volta à tela inicial | n/a |
| Som | Alterna | M | Liga ou desliga o som da sessão | Ícone e texto trocam; libera o áudio |
| Tela cheia | Entra ou sai | F | `requestFullscreen` ou saída | Ícone troca; a recusa mostra o aviso de 2 s |
| Área vazia | Nada | n/a | n/a | n/a |

**Ordem de foco (Tab):** Começar (foco inicial), Enviar dados de uso, Política de privacidade, Som, Tela cheia. Enter e Espaço acionam o controle em foco; os atalhos M (som) e F (tela cheia) funcionam com qualquer foco.

**Pontos de atenção:** a decisão de que só o botão inicia muda o protótipo, onde qualquer clique iniciava; o evento de início (`demo_started`) só é enviado se "Enviar dados" estiver ligado; o texto do modal de política é conteúdo jurídico e fica fora desta spec.

---

## Data Requirements

| Dado | Dono | Tela faz | Nota |
|---|---|---|---|
| Preferência de som (ligado ou mudo) | Sessão (jogo) | lê e escreve | Persiste só na sessão; vale também depois de recomeçar |
| Escolha de enviar dados de uso | Telemetria | lê e escreve | Persiste só na sessão; desligada, nenhum evento sai |
| Suporte a tela cheia | Navegador | lê (`requestFullscreen` existe?) | Decide se o botão aparece |
| Tipo de ponteiro (fino ou grosso) | Navegador | lê | Decide o rótulo e as dicas de teclado |
| Orientação | Navegador | lê | Retrato dispara o aviso (P4) |
| Texto da política e link completo | Conteúdo jurídico | lê | Texto externo à spec; vem de arquivo de strings |
| Estado de áudio (bloqueado ou liberado) | Navegador | lê e escreve | Libera ao 1º gesto |

**Atualização:** a tela lê tudo ao abrir; muda só quando o jogador altera um toggle ou gira o celular (evento `resize`), nunca por polling.
**Nulo:** sem suporte a tela cheia, o botão não aparece; sem política disponível, o link some e o aviso mantém só o texto curto.

Regra: nenhum dado do jogador é guardado além da sessão. As escolhas ficam em memória, não em cookie nem em armazenamento do navegador, até haver base legal definida (ver Open Questions).

---

## Events Fired

Telemetria da demo (snake_case, passado). Só sai se "Enviar dados de uso" estiver ligado.

**Eventos antes do Começar** (`sound_toggled`, `fullscreen_toggled`, `privacy_opened`): ficam em memória e só são enviados no Começar, se a caixa estiver ligada nesse momento; se estiver desmarcada, são descartados.

| Evento | Quando | Dados |
|---|---|---|
| `demo_started` | Começar (só a 1ª vez da sessão; recomeços não repetem) | tipo de entrada (toque, mouse, teclado), tipo de ponteiro, orientação, som ligado ou mudo |
| `fullscreen_toggled` | Tela cheia | ligado ou desligado |
| `sound_toggled` | Som alterna | ligado ou mudo |
| `privacy_opened` | abre a política | n/a |

**Sem evento** (e nada é enviado): ligar ou desligar "Enviar dados de uso" (a própria escolha não é registrada remotamente), Fechar o modal, a pulsação do botão. Nenhum evento dispara efeito de jogo. A lista final é do spike e do `analytics-engineer`.

---

## Transitions & Animations

Valores provisórios, ajustáveis no `config.js`.

| Momento | Efeito | Duração |
|---|---|---|
| Abrir a tela | Aparece pronta, sem animação de entrada | 0 |
| Começar → Pátio | Troca instantânea | 0 |
| Botão Começar em repouso | Pulso suave | ~1 Hz |
| Toggle (som, dados) | Troca de ícone e texto no mesmo quadro | 1 quadro |
| Modal de política | Aparece e fecha instantâneo | 0 |
| Aviso "Tela cheia indisponível" | Aparece e some sozinho | 2 s |
| Retrato ↔ paisagem | O aviso (P4) entra e sai sem animação | 0 |

Com `prefers-reduced-motion`: o botão não pulsa (destaque fixo). Nenhuma animação bloqueia a entrada.

---

## Input Method Completeness Checklist

| Verificação | Estado | Nota |
|---|---|---|
| Toda ação alcançável só por toque | Sim | Começar, toggles, política, Som e Tela cheia têm alvo ≥ 40×40 |
| Toda ação alcançável só por mouse | Sim | Mesmos alvos |
| Toda ação alcançável só por teclado | Sim | Tab, Enter, Espaço, Esc, M e F |
| Nenhuma informação só em hover | Sim | Rótulos e estados são texto fixo |
| Nenhum gesto exclusivo de toque | Sim | Só toque simples; `touch-action: none` |
| Confirmação contra toque errado | Sim | Só o botão Começar inicia; tocar numa área vazia não faz nada |
| Foco visível para teclado | Sim | Contorno de 2 px |
| Gamepad | Não | Fora do escopo da demo (`Gamepad Support: None`) |
| Funciona em retrato | Não | O aviso "gire o celular" (P4) cobre a tela |

---

## Accessibility

Nível comprometido em `design/accessibility-requirements.md`: Basic + 3 extras (movimento reduzido, alvos de 40 px, confirmação sem pressa). Esta seção registra o que a tela garante.

- **Texto:** aviso, rótulos e botão em 12 px lógicos; título em 20 px; só a dica de teclado em 8 px (P3). Contraste mínimo 4,5:1, com as cores da art bible (ainda inexistente).
- **Cor nunca é o único sinal:** os toggles têm ícone e texto ("ligado/desligado"), e a caixa de dados tem marca e texto.
- **Alvos:** 40×40 lógicos no mínimo, com 4 px entre eles.
- **Movimento:** o único movimento é o pulso do botão, fixo com `prefers-reduced-motion`.
- **Sem tempo:** nenhuma ação é cronometrada; a única temporização é o aviso de 2 s de tela cheia indisponível, que é informativo.
- **Fotossensibilidade (Basic):** o aviso "Contém efeitos de luz rápidos." fica visível antes do Começar.
- **Privacidade:** o jogador pode recusar o envio de dados sem perder nada do jogo.
- **Não coberto:** leitor de tela (canvas) e remapeamento de teclas, registrados em Known Intentional Limitations do documento de acessibilidade.

---

## Localization Considerations

- Idioma da demo: pt-BR, textos em arquivo de strings (chave → texto), nunca dentro da tela.
- Chaves próprias: "TOQUE PARA COMEÇAR", "CLIQUE OU ENTER PARA COMEÇAR", "Som: ligado", "Som: desligado", "Enviar dados de uso", "Tela cheia", "Sair da tela cheia", "Tela cheia indisponível", "Política de privacidade", o aviso de 2 linhas, o aviso de fotossensibilidade e o texto do modal.
- Limites de caracteres (P3, com 40% de margem): aviso de fotossensibilidade 40 (o texto tem 30); botão Começar 20 (a largura de 240 px comporta até 34); aviso 60 por linha; rótulos de toggle 22; link da política 22. "TOQUE PARA COMEÇAR" tem 18 caracteres e cabe.
- O título do jogo ("Necromancia Corporativa") e a frase "A Empresa está ouvindo." são conteúdo de marca; entram na lista de tradução da Narrativa.
- Outro idioma só troca o arquivo de strings.

---

## Acceptance Criteria

1. **GIVEN** a demo recém-aberta em paisagem, **WHEN** a tela inicial aparece, **THEN** mostra o título, a frase, o botão Começar com foco, o aviso de privacidade, a caixa "Enviar dados de uso" ligada e os botões de som e de tela cheia.
2. **GIVEN** a tela inicial, **WHEN** o jogador toca ou clica em Começar (ou aperta Enter ou Espaço com o foco no botão), **THEN** o jogo vai ao Pátio do Dia 1 e o áudio é liberado.
3. **GIVEN** a tela inicial, **WHEN** o jogador toca numa área vazia, **THEN** nada acontece.
4. **GIVEN** o toque em Som (ou a tecla M), **WHEN** o jogador alterna, **THEN** ícone e texto trocam no mesmo quadro e nada toca com o som desligado; a escolha persiste ao recomeçar na mesma sessão.
5. **GIVEN** "Enviar dados de uso" desligado, **WHEN** o jogador começa, **THEN** nenhum evento de telemetria é enviado durante a sessão, e o jogo funciona igual.
6. **GIVEN** "Enviar dados de uso" ligado, **WHEN** o jogador começa, **THEN** o evento `demo_started` é enviado.
7. **GIVEN** um navegador sem suporte a tela cheia (iPhone Safari), **WHEN** a tela abre, **THEN** o botão Tela cheia não aparece.
8. **GIVEN** um navegador que recusa a tela cheia, **WHEN** o jogador toca o botão, **THEN** aparece "Tela cheia indisponível" por 2 s e nada mais muda.
9. **GIVEN** o link da política, **WHEN** o jogador o aciona, **THEN** o modal abre por cima, com resumo e link externo, e Fechar ou Esc voltam à tela inicial sem mudar nada.
10. **GIVEN** um celular em retrato, **WHEN** a tela abre, **THEN** aparece o aviso "gire o celular" e Começar não responde até girar.
11. **GIVEN** uma tela de 844×390 em paisagem, **WHEN** a tela aparece, **THEN** nenhum controle fica cortado e todo alvo mede ao menos 40×40 lógicos.
12. **GIVEN** uma tela de 844×340, **WHEN** a tela aparece, **THEN** nenhum controle fica cortado e todo alvo mede ao menos 40 lógicos (≈ 37 CSS px).
13. **GIVEN** qualquer controle, **WHEN** o jogador toca, **THEN** a resposta visual aparece em até 1 quadro e a troca de tela em até 100 ms (meta; medida no spike).
14. **GIVEN** um teclado, **WHEN** o jogador percorre com Tab, **THEN** a ordem é Começar, Enviar dados, Política, Som, Tela cheia, sem sair da tela.
15. **GIVEN** `prefers-reduced-motion`, **WHEN** a tela está em repouso, **THEN** o botão Começar não pulsa.
16. **GIVEN** a tela de Resultados, **WHEN** o jogador volta à tela inicial, **THEN** as escolhas de som e dados da sessão continuam como estavam.

17. **GIVEN** a caixa "Enviar dados" ligada, **WHEN** o jogador alterna o som, desmarca a caixa e começa, **THEN** nenhum evento da sessão é enviado, inclusive o do som.

18. **GIVEN** a tela inicial, **WHEN** ela abre, **THEN** o aviso "Contém efeitos de luz rápidos." aparece junto do aviso de privacidade, sem sobrepor a caixa de dados nem o link da política.

**Evidência (UI, BLOCKING):** screenshots retidos em `production/qa/evidence/` da tela em paisagem (desktop e celular, com e sem tela cheia disponível), com o modal da política aberto e em retrato com o aviso.

---

## Open Questions

| # | Pergunta | Dono | Resolver até |
|---|---|---|---|
| 1 | As escolhas de som e dados ficam só em memória (perdem ao recarregar). Guardar no navegador exige base legal? Decidir com a revisão jurídica | Brief + jurídico | Antes de publicar |
| 2 | Texto final do aviso de privacidade e do modal da política (LGPD, dados anônimos, sem nome nem e-mail); o jurídico valida também o padrão "Enviar dados" ligado (opt-out) | Brief + jurídico | Antes de publicar |
| 3 | Só o botão Começar inicia o jogo (no protótipo qualquer clique iniciava): confirmar no teste com jogadores | UX | Spike |
| 4 | O jogador toca na tela toda esperando iniciar? Medir quantos tocam fora do botão | UX + analytics | Spike |
| 5 | ~~Padrão P16 (Toggle) a registrar~~ Resolvida: P16 registrado na biblioteca | UX | Resolvida |
| 6 | Arte da tela (marca, goblin, criatura) e fonte do título dependem da art bible | Art | Pré-produção |
| 7 | Nível de acessibilidade do projeto (`/ux-design accessibility`) | UX | Pré-produção |
| 8 | Telemetria da tela: lista final de eventos e se a escolha de dados deve ser registrada em algum lugar | Analytics + brief | Spike |
