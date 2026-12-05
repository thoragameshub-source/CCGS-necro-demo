# HUD Design

> **Status**: In Review
> **Author**: user + ux-designer
> **Last Updated**: 2026-12-05
> **Platform Targets**: Web (desktop e celular em paisagem); toque e mouse iguais, teclado como atalho
> **Template**: HUD Design

---

## HUD Philosophy

A HUD do pátio é o painel do expediente: poucos números sempre à vista, o resto no terminal. Ela existe para o jogador decidir se vale ir ao terminal, à bancada ou à Arena, sem ler tabela.

- **Mínima:** só verba, dia e rodada, cota e meta, e o recado da Empresa. Estoque, estado das estações e pontos ficam no terminal (Depósito, Relatório, Manutenção).
- **O mundo é o protagonista:** a HUD é uma faixa fina e translúcida em cima e outra embaixo, sobre o pátio, sem cobrir nenhuma estação. Vale **só no pátio**; as outras telas mantêm as barras do P5.
- **O recado é lido, não respondido:** o único texto que muda sozinho (recado da Empresa, comunicado do RH, legenda do Rádio Coach) dura o suficiente para ler e nunca exige ação.
- **Nada só por cor ou som:** estado e alerta sempre vêm com texto.
- **Toque seguro:** a HUD não move o jogador. A faixa absorve o toque, exceto o botão de mudo.

---

## Information Architecture

### Full Information Inventory

| Informação | Fonte | Na HUD? |
|---|---|---|
| Verba | Expediente | Sim |
| Luz de verba inconclusiva | Expediente | Sim, como texto junto da verba |
| Dia e rodada atual (x/5) | Expediente | Sim |
| Cota (x/5) e meta de resultado (+30) | Expediente e `config.js` | Sim |
| Recado da Empresa e comunicado do RH | Expediente e RH | Sim, temporário |
| Legenda do Rádio Coach | Áudio e Arena | No pátio, sim, temporária (abertura do dia); na Arena, a legenda é da própria tela (`arena.md`, Resolvida) |
| Mudo (som ligado ou desligado) | Sessão | Sim, como controle |
| Pausa (botão) | Sessão | Sim, como controle; para os temporizadores do recado e da legenda |
| Dica "Clique no chão para andar; clique numa estação para usá-la" | Onboarding | Só no começo do Dia 1 |
| Estoque (peças, runas, equipamentos, ingredientes, poções) | Estoque | Não: Depósito e Relatório |
| Corpo ou criatura em espera | Estações | Não: Relatório e estações |
| Níveis das estações e pontos de melhoria | Manutenção | Não: Manutenção |
| E-mail novo do colega (●) | Terminal | Não na HUD; ver Open Questions |
| Índice oculto e faixa de eficiência | Expediente | Só em modo de desenvolvimento |
| Telemetria e dados de uso | Telemetria | Nunca |

### Categorization

| Categoria | Itens |
|---|---|
| **Sempre visível** | Verba (com a luz inconclusiva), dia e rodada, cota e meta, pausa, mudo |
| **Temporário (por evento)** | Recado da Empresa e comunicado do RH, legenda do Rádio Coach, dica de início |
| **Sob demanda (terminal)** | Estoque, corpo ou criatura em espera, níveis, pontos, e-mails |
| **Só desenvolvimento** | Índice e faixa de eficiência |
| **Fora da HUD** | Telemetria e dados de uso |

---

## Layout Zones

**As contas (12 px, avanço de 7 px, linhas de 16 px, margem de 8 px):** a faixa de cima tem 40 px (2 linhas mais margem); "Verba 1200 inconclusiva" tem 23 caracteres, cerca de 160 px; "Meta +30", cerca de 56 px; mudo de 40×40 no canto direito. O recado não cabe na faixa de cima sem comprimir os números, então fica numa faixa temporária logo abaixo (y 40–72), de duas linhas de até 60 caracteres; as estações começam em y 80, então ela não cobre nenhuma. A faixa de baixo (y 320–360) só aparece quando o Rádio Coach fala; o Terminal fica a 2 px dela, mas o fundo é translúcido.

```text
PÁTIO (640×360, HUD sobreposto ao mundo)
┌──────────────────────────────────────────────────────────────────┐
│ Verba 1200 inconclusiva   Cota 2/5     [Índice só em dev] ❚❚  🔇│ y 0–40  (faixa de cima, absorve toque)
│ Dia 2 · Rodada 3/5        Meta +30                [40×40] [40×40]│
│ ┌ Recado: "A Empresa agradece o seu período."  (temporário) ────┐ │ y 40–72
│ └───────────────────────────────────────────────────────────────┘ │
│                                                                  │
│     (pátio: estações e chão, 360 px de altura total)             │
│                                                                  │
│ ┌ RÁDIO COACH ─────────────────────────────────────────────────┐ │ y 320–360 (só quando fala)
│ │ "Fala do coach em até 60 caracteres."                        │ │
│ └──────────────────────────────────────────────────────────────┘ │
└──────────────────────────────────────────────────────────────────┘
```

- **Faixa de cima (y 0–40):** fixa. Coluna 1 (x 8): verba e, na linha de baixo, "Dia N · Rodada x/5". Coluna 2 (x 200): cota e meta. Canto direito: mudo (x 592–632) e pausa (x 544–584), 40×40 cada; os dois respeitam a margem de 8 px mais a área segura do aparelho (`env(safe-area-inset-right)`). Fundo escuro translúcido.
- **Faixa do recado (y 40–72):** temporária, de 600 px de largura, duas linhas de 12 px.
- **Faixa do coach (y 320–360):** temporária; no Dia 1 também leva a dica de início, até o primeiro toque no chão. Se a legenda e a dica coincidem, a legenda passa à frente; a dica volta quando a legenda some, se o chão ainda não foi tocado.
- **Onde o coach fala:** a abertura do dia, no pátio (esta faixa); a vitória e a derrota, na Arena, no estado Resolvida. Lá a HUD fica oculta e a legenda é uma linha da própria tela (`arena.md`), fixa até o Coletar. Em Aguardando e Em luta o coach não fala.
- **Toque:** só a faixa de cima absorve o toque (menos os botões de pausa e mudo, que agem); as duas faixas temporárias deixam o toque passar para o mundo, para não comer toques quando aparecem.
- **Escala:** a HUD ancora no quadro lógico de 640×360, não na tarja de letterbox (P1).
- **Variante do P5:** "pátio sem barras, HUD sobreposto"; registrar no P5 quando a spec fechar.

---

## HUD Element Specifications

| Elemento | Zona | Quando aparece | Dado e dono | Prioridade |
|---|---|---|---|---|
| Verba | Faixa de cima, coluna 1, linha 1 | Sempre | Expediente | MUST KEEP |
| Luz de verba inconclusiva | Mesma linha, ao lado da verba, texto "inconclusiva" | Só quando a verba está inconclusiva | Expediente | MUST KEEP |
| Dia e rodada | Faixa de cima, coluna 1, linha 2 | Sempre | Expediente | MUST KEEP |
| Cota e meta | Faixa de cima, coluna 2 | Sempre | Expediente e `config.js` | MUST KEEP |
| Mudo | Faixa de cima, canto direito, 40×40 | Sempre | Sessão | MUST KEEP |
| Pausa | Faixa de cima, ao lado do mudo (x 544–584), 40×40 | Sempre | Sessão | MUST KEEP |
| Índice e faixa de eficiência | Faixa de cima, entre cota e mudo | Só em modo de desenvolvimento | Expediente | CAN HIDE |
| Recado da Empresa ou comunicado do RH | Faixa do recado (y 40–72) | Por evento; dura pelo menos 5 s | Expediente e RH | SHOULD KEEP |
| Legenda do Rádio Coach (pátio) | Faixa de baixo | Enquanto o coach fala, pelo menos 5 s; passa à frente da dica | Áudio | MUST KEEP (quando há voz) |
| Dica de início | Faixa de baixo | Dia 1, até o primeiro toque no chão; cede à legenda e volta depois | Onboarding | CAN HIDE |

Todo texto em 12 px, sobre fundo translúcido que mantém o contraste de 4,5:1.

---

## HUD States by Gameplay Context

| Contexto | A HUD do pátio | O que aparece no lugar |
|---|---|---|
| Pátio andando (exploração) | Completa | n/a |
| Estação aberta (Junção, Ressurreição, Armamento, Alquimia, Depósito) | Oculta | Moldura P5 da própria tela, com saldo, rodada e Voltar |
| Terminal aberto | Oculta | Moldura P5 do terminal |
| Arena (Aguardando, Em luta, Resolvida) | Oculta | A moldura própria da `arena.md`; a legenda do coach da vitória e da derrota é uma linha da Resolvida |
| Balanço e Resultados | Oculta | A moldura de `balanco-resultados.md` |
| Pausa (botão, P ou Esc, no pátio) | Visível, esmaecida; os temporizadores do recado e da legenda param | Painel "Pausa" por cima |
| Retrato ou aba em segundo plano | Oculta | Aviso "gire o celular" (P4) |
| Diálogo ou cutscene | Não existe na demo | O Rádio Coach é legenda, não cutscene |

- **Recado que chega fora do pátio:** o recado do RH também vai por e-mail (o registro). Proposta: o último recado pendente aparece quando o jogador volta ao pátio, no máximo 1.
- **Lacuna que sobra (gap 3 dos padrões):** a HUD só resolve o mudo **no pátio**. Nas telas com a moldura P5 o mudo fica só no teclado (M); no celular o jogador precisaria voltar ao pátio. Fica como pergunta aberta, e a recomendação é pôr o mudo na barra de estado do P5.

---

## Information Hierarchy

| Prioridade | Elementos | Regra |
|---|---|---|
| **MUST KEEP** | Verba (com a luz inconclusiva), dia e rodada, cota e meta, pausa, mudo; legenda do Rádio Coach quando há voz (é legenda de áudio) | Nunca são escondidos nem cortados |
| **SHOULD KEEP** | Recado da Empresa e comunicado do RH | Esperam na fila se houver outro temporário na tela |
| **CAN HIDE** | Dica de início, índice e faixa (só em desenvolvimento) | Somem primeiro quando falta espaço |
| **ALWAYS HIDE** | Estoque, estado das estações, pontos, telemetria, índice em produção | Ficam no terminal ou fora do jogo |

Ordem de corte se faltar espaço: dica, depois índice, depois recado. A legenda do coach nunca é cortada: se coincide com a dica, a dica espera. A faixa de cima nunca encolhe nem perde itens.

---

## Visual Budget

| Item | Limite |
|---|---|
| Elementos simultâneos | no máximo 9 (verba, luz, dia e rodada, cota e meta, pausa, mudo, recado, legenda, dica) mais o índice em desenvolvimento; legenda e dica dividem a faixa de baixo, então nunca aparecem juntas |
| Faixas simultâneas | no máximo 3: cima (fixa), recado e legenda |
| Tela ocupada, regime normal | 11,1% (só a faixa de cima: 640×40 de 640×360) |
| Tela ocupada, pior caso | cerca de 30% (cima 11,1% + recado 8,3% + legenda 10,8%) |
| Estações cobertas | nenhuma pela faixa de cima ou do recado (estações começam em y 80); a faixa de baixo invade o Terminal em 2 px (translúcida, OQ 10) |
| Texto | só 12 px, nunca 8 px |

Se o pior caso incomodar nos testes, o primeiro corte é a dica de início, que já é CAN HIDE.

---

## Feedback & Notification Systems

No protótipo o recado da Empresa é a "última mensagem" e fica na faixa até outra chegar. Esta spec o torna uma fila com prioridade e duração mínima, porque alguns recados carregam informação de decisão (por exemplo, "Cota cumprida: o terminal aguarda o ponto").

| Aviso | Texto (exemplo) | Duração | Prioridade |
|---|---|---|---|
| Cota cumprida | "Retorno da arena: +N. Cota cumprida: o terminal aguarda o ponto." | **Fica até o jogador abrir o terminal** | 1 (a mais alta) |
| Comunicado do RH | "RH: Excelente trabalho…" ou "Há espaço para melhorar…" | 8 s | 2 (passa à frente da fila) |
| Resultado de estação | "Corpo montado…", "Criatura reanimada…", "Criatura equipada: item" | 6 s | 3 |
| Retorno da Arena (sem cota) | "Retorno da arena: +N." | 6 s | 3 |
| Verba do dia e empréstimo | "A Empresa liberou a verba do dia…", "Empréstimo concedido…" | 6 s | 3 |
| Legenda do Rádio Coach (pátio) | a fala do coach | duração da fala, no mínimo 5 s | própria faixa, não entra na fila; na Arena a legenda é da `arena.md` |

**Regras da fila:**
- Um recado visível por vez, na faixa abaixo da barra de cima (y 40–72).
- Os que chegam enquanto outro está na tela esperam. O limite de 2 (`hud_queue_max`) vale só para a prioridade 3: se chegar um terceiro, o mais antigo é descartado. A Cota cumprida e o RH (prioridades 1 e 2) ficam fora do limite e nunca são descartados.
- As prioridades 1 e 2 passam à frente da fila; a Cota cumprida nunca é interrompida. O RH que chega enquanto ela está fixa espera, e aparece junto com os demais depois que o terminal abre e o jogador volta ao pátio.
- **Avisos informativos de 2 s** ("Tela cheia indisponível", "Link copiado") ficam fora desta fila: pertencem à tela que os dispara (tela inicial, pré-wishlist). Não carregam decisão.
- **O recado que chega fora do pátio** (estação, terminal, Arena) espera: aparece quando o jogador volta, e o último pendente vale.
- **Pausa:** os temporizadores param (a faixa esmaece junto da HUD).
- O mínimo de 6 s respeita a regra de acessibilidade de 5 s para informação de decisão.
- Não há como dispensar com toque: a faixa deixa o toque passar para o mundo (decisão da Layout Zones).
- **Legenda do coach no pátio:** faixa de baixo; aparece com a fala, fica pelo menos 5 s e só some quando a fala acaba. Passa à frente da dica de início.
- **Legenda do coach na Arena:** fora da HUD; linha fixa da Resolvida até o Coletar (`arena.md`).
- **Sem som próprio:** nenhum recado depende de som; o clique de UI e o som do Coach são do `audio-director`.

**Sem fila:** a dica de início do Dia 1 (faixa de baixo, até o primeiro toque no chão) e o mudo.

---

## Platform Adaptation

- **Web, desktop e celular em paisagem.** A HUD ancora no quadro lógico de 640×360 (P1), com margem de 8 px; em tela fracionária o letterbox fica fora dela.
- **Toque:** pausa e mudo são os únicos controles, de 40×40 lógicos cada. A pausa age no `pointerdown`; o mudo age no `pointerup` (exceção do P2: ligar o som é gesto de ativação do áudio, a confirmar no spike). A faixa absorve o toque. A 340 px de altura o alvo mede ≈ 37 CSS px (limitação conhecida).
- **Mouse e teclado:** clique na pausa e no mudo; atalhos P ou Esc e M. Nenhum outro controle.
- **iPhone em paisagem:** o notch pode cobrir cerca de 44 CSS px nas laterais. Os dois botões respeitam a margem de 8 px lógicos mais `env(safe-area-inset-right)`; a verificação em aparelho fica para o spike.
- **Gamepad:** não há (`Gamepad Support: None`).
- **Retrato:** o aviso "gire o celular" (P4) cobre tudo e a HUD fica oculta.

---

## Accessibility

Nível comprometido em `design/accessibility-requirements.md`: Basic + 3 extras.

- **Texto:** 12 px lógicos em tudo, sobre fundo translúcido que mantém o contraste de 4,5:1 (a opacidade fica em Tuning Knobs).
- **Cor nunca é o único sinal:** a verba inconclusiva é texto ("inconclusiva"); a Cota cumprida é texto.
- **Alvos:** pausa e mudo de 40×40, separados por 4 px.
- **Pausa por toque:** o botão da faixa de cima pausa os temporizadores do recado e da legenda no pátio. Na Arena a pausa é da própria tela.
- **Legenda do coach:** no pátio na faixa de baixo e na Arena na Resolvida; nenhuma fala fica sem texto.
- **Movimento:** nenhuma animação obrigatória; os recados aparecem e somem sem animação.
- **Sem pressa:** recados com pelo menos 6 s; a Cota cumprida fica até o terminal abrir; a legenda do coach fica pelo menos 5 s (legenda de áudio, exigência do Basic).
- **Pausa:** os temporizadores param.
- **Fotossensibilidade:** nenhum brilho nem piscada.
- **Não coberto:** leitor de tela (canvas), registrado em Known Intentional Limitations.

---

## Tuning Knobs

Valores no `config.js`.

| Variável | Padrão | Faixa | Efeito |
|---|---|---|---|
| `hud_recado_secs` | 6 | 5–15 | Duração do recado comum (mínimo de 5 s por acessibilidade) |
| `hud_rh_secs` | 8 | 5–20 | Duração do comunicado do RH |
| `hud_queue_max` | 2 | 0–5 | Recados esperando na fila |
| `hud_coach_min_secs` | 5 | 5–10 | Tempo mínimo da legenda do coach |
| `hud_bg_alpha` | 0,8 | 0,6–1 | Opacidade do fundo das faixas; abaixo do mínimo, o contraste de 4,5:1 não vale |

A altura da faixa de cima (40 px) e o corpo do texto (12 px) não são ajustáveis.

---

## Acceptance Criteria

1. **GIVEN** o pátio em paisagem, **WHEN** abre, **THEN** a faixa de cima mostra verba, dia e rodada, cota e meta, e o mudo, tudo em 12 px.
2. **GIVEN** a HUD do pátio, **WHEN** está na tela, **THEN** nenhuma estação fica coberta pelas faixas.
3. **GIVEN** um toque na faixa de cima fora do mudo, **WHEN** o jogador toca, **THEN** o goblin não anda.
4. **GIVEN** o mudo, **WHEN** o jogador solta o toque (`pointerup`), clica ou aperta M, **THEN** o ícone e o texto trocam no mesmo quadro e nada toca com o som desligado.
5. **GIVEN** a verba inconclusiva, **WHEN** a HUD atualiza, **THEN** aparece o texto "inconclusiva" ao lado da verba.
6. **GIVEN** um recado comum, **WHEN** chega, **THEN** aparece na faixa de y 40–72 por pelo menos 6 s; no máximo 2 esperam na fila.
7. **GIVEN** "Cota cumprida", **WHEN** o aviso aparece, **THEN** permanece até o jogador abrir o terminal.
8. **GIVEN** um comunicado do RH com outro recado na tela, **WHEN** chega, **THEN** passa à frente da fila e dura 8 s.
9. **GIVEN** um recado que chega com uma estação, o terminal ou a Arena aberta, **WHEN** o jogador volta ao pátio, **THEN** o último pendente aparece.
10. **GIVEN** uma fala do Rádio Coach no pátio, **WHEN** ela toca, **THEN** a legenda aparece na faixa de baixo por pelo menos 5 s e só some quando a fala acaba; a vitória e a derrota na Arena são legendadas na Resolvida (`arena.md`, AC 24).
11. **GIVEN** a pausa, **WHEN** o jogador pausa no pátio, **THEN** os temporizadores do recado e da legenda param.
12. **GIVEN** uma estação, o terminal, a Arena, o Balanço ou os Resultados abertos, **WHEN** a tela aparece, **THEN** a HUD do pátio não aparece.
13. **GIVEN** um celular em retrato, **WHEN** o pátio abre, **THEN** aparece o aviso "gire o celular" e a HUD fica oculta.
14. **GIVEN** telas de 844×390 e 844×340 em paisagem, **WHEN** o pátio abre, **THEN** nenhum elemento fica cortado e o mudo mede ao menos 40 lógicos.
15. **GIVEN** a HUD sobre qualquer parte do pátio, **WHEN** se mede, **THEN** o contraste do texto é de pelo menos 4,5:1.
16. **GIVEN** o mudo ou a pausa, **WHEN** o jogador solta o toque no mudo ou toca a pausa, **THEN** a resposta visual aparece em até 1 quadro.
17. **GIVEN** o Dia 1, **WHEN** o jogador toca o chão pela primeira vez, **THEN** a dica de início some e não volta.
18. **GIVEN** um celular em paisagem, **WHEN** o jogador toca o botão de pausa da faixa de cima, **THEN** os temporizadores do recado e da legenda param, o painel "Pausa" abre e o botão mede ao menos 40×40 lógicos.
19. **GIVEN** a dica de início na faixa de baixo no Dia 1, **WHEN** uma fala do coach começa, **THEN** a legenda ocupa a faixa e a dica volta quando a legenda some, se o chão ainda não foi tocado.
20. **GIVEN** a Cota cumprida fixa e um RH e três recados comuns chegando, **WHEN** a fila se forma, **THEN** o RH nunca é descartado e dos comuns ficam no máximo 2 esperando.

**Evidência (UI, BLOCKING):** screenshots retidos em `production/qa/evidence/` do pátio com recado, com a legenda do coach, com "Cota cumprida", com verba inconclusiva, em pausa e em retrato.

---

## Open Questions

| # | Pergunta | Dono | Resolver até |
|---|---|---|---|
| 1 | Mudo nas telas com moldura P5 (terminal, estações, Arena): pôr na barra de estado do P5 (recomendado) ou só pelo atalho M | UX | Antes de implementar |
| 2 | ~~Pausa por toque no pátio~~ Resolvida: botão de 40×40 na faixa de cima (AC 18) | UX | Resolvida |
| 3 | "Rodada x/5" e "Cota x/5" mostram quase o mesmo número; manter os dois? | Design | Teste com jogadores |
| 4 | Mensagem nova do colega: mostrar um selo ● no Terminal do pátio? | UX | Próxima revisão do terminal |
| 5 | Notch do iPhone em paisagem: a margem de 8 px basta? | Spike | Spike em aparelho |
| 6 | Mostrar "criatura ou corpo em espera" na HUD? Hoje só na estação e no Relatório | Design | Teste com jogadores |
| 7 | Textos de recado de até 120 caracteres (2 linhas de 60): conferir os do protótipo e da narrativa | Narrativa | Antes da implementação |
| 8 | Registrar no P5 a variante "pátio com HUD sobreposto" e fechar os gaps 3, 4 e 6 da biblioteca | UX | Quando a spec for aprovada |
| 9 | O contraste de 4,5:1 depende da paleta final e do fundo translúcido | Art | Pré-produção |
| 10 | O Terminal está 2 px dentro da faixa de baixo (y 322 contra 320) | Level | Na implementação |
| 11 | Quando o coach fala (abertura no pátio; vitória e derrota na Arena) e se há voz ou só texto | Áudio + brief | Pré-produção |
