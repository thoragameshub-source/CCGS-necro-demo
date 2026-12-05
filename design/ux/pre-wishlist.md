# UX Spec: Pré-wishlist (botão e fluxo)

> **Status**: In Review
> **Author**: user + ux-designer
> **Last Updated**: 2026-12-05
> **Journey Phase(s)**: Fim de dia: convite para entrar na lista de interesse do jogo completo
> **Platform Target**: Web (desktop e celular em paisagem); toque e mouse iguais, teclado como atalho
> **Template**: UX Spec

---

## Purpose & Player Need

Convida quem gostou do jogo a entrar na lista de interesse do jogo completo (PC e/ou app). Para o projeto, é a medida de tração mais direta; para o jogador, é um jeito de dizer "quero mais" sem compromisso.

- **Necessidade:** saber, em poucos segundos, o que é a lista, o que acontece com o e-mail e que sair para o formulário não faz perder o jogo.
- **Falha da tela:** o botão passa despercebido, parece anúncio, não explica o uso do e-mail, abre uma aba bloqueada pelo navegador, ou o jogador sai e não sabe voltar.

---

## Player Context on Arrival

- Acabou de fechar um dia (Balanço) ou os 5 dias (Resultados). É o momento de mais satisfação com o jogo e de menos pressão: não há luta nem verba pendente.
- Aparece do Dia 1 em diante; nunca antes, para não interromper quem ainda está aprendendo.
- Pode estar em celular em paisagem, sem teclado, com a barra do navegador visível.

---

## Navigation Position

- Componente embutido no Balanço (do Dia 1 em diante) e na tela de Resultados. Não é uma tela própria.
- Do botão sai para uma aba externa (o formulário). O jogo permanece onde estava, pausado enquanto a aba fica em segundo plano (P4).
- Profundidade: 1 nível (Balanço ou Resultados → formulário externo).

---

## Entry & Exit Points

| Entrada | Origem | Dado levado |
|---|---|---|
| O componente aparece | Balanço de cada dia concluído (do Dia 1 em diante) | origem (`balanco_d1` a `balanco_d5`), se "Enviar dados de uso" está ligado |
| O componente aparece | Resultados (fim dos 5 dias) | origem (`resultados`) |

| Saída | Destino | Condição |
|---|---|---|
| Toque ou clique no botão | Formulário externo, em aba nova | abre no próprio toque; o jogo continua na aba original |
| Continuar (botão do Balanço ou dos Resultados) | Próximo dia ou Resultados | sempre disponível; o botão de pré-wishlist nunca bloqueia |
| Copiar link ou Abrir (fallback) | Formulário externo, ou cópia do link | só depois do primeiro clique |

---

## Layout Specification

### ASCII Wireframe

Componente embutido no Balanço e nos Resultados, que ainda não têm spec; aqui está só a faixa e o que ela cobra dessas telas.

```text
FAIXA DE PRÉ-WISHLIST (624×96, ancorada no fim do conteúdo)
┌──────────────────────────────────────────────────────────────┐
│ Quer jogar o jogo completo?                                  │ 12 px, negrito
│ Entre na lista de interesse (formulário externo). Usamos seu │ 12 px, 2 linhas
│ e-mail só para avisar do lançamento.                         │
│ [ QUERO SABER DO JOGO ]      [Como usamos seu e-mail]  │ 40 px de altura
└──────────────────────────────────────────────────────────────┘

NO BALANÇO (esboço; o Balanço ganha spec própria)
│ (conteúdo do Balanço, 184 px)                                  │
│ ┌ faixa de pré-wishlist (96 px) ────────────────────────────┐ │
│ [Continuar]                                                    │ barra de ações

DEPOIS DO CLIQUE (linha de ação; o link de detalhes sai)
│ [ Abrir o formulário de novo ]  [Copiar link]  [Abrir]       │ 40 px
```

### Layout Zones

- **Faixa (624×96 px):** ancorada no fim do conteúdo, logo acima da barra de ações. Deixa **184 px** para o conteúdo do Balanço (restrição para a spec dele).
- **Título e texto (12 px):** pergunta de uma linha e explicação em duas linhas, até 60 caracteres por linha (P3).
- **Linha de ação (40 px):** o botão (280 px) à esquerda e o link "Como usamos seu e-mail" (40 px de altura) à direita, separados por 8 px ou mais.
- **Fallback:** aparece depois do primeiro clique, na própria linha de ação, ao lado de "Abrir o formulário de novo" (280 px + 8 + cerca de 100 + 8 + cerca de 60, cabe em 624). O link "Como usamos seu e-mail" sai da faixa nesse estado (o texto de detalhes continua na tela inicial e na faixa antes do clique). A faixa continua com 96 px.
- **Peso visual:** o botão é secundário em relação ao Continuar (contorno, sem preenchimento forte), para não parecer propaganda; fica sempre visível, sem rolagem.
- **Decisões:** o texto da faixa é rascunho (o consentimento final é o do formulário); o link de detalhes reaproveita o modal informativo da tela inicial.

### Component Inventory

| Componente | Padrão | Nota |
|---|---|---|
| Botão "Quero saber do jogo" | P2 | 280×40; abre no próprio toque |
| Link "Como usamos seu e-mail" | P2, P13 | Abre o mesmo modal informativo da tela inicial |
| Texto de apresentação | P3 | 12 px, 2 linhas |
| Fallback (Copiar link, Abrir) | P2 | Visível depois do primeiro clique, sem detectar bloqueio |

### Information Hierarchy

1. O botão e a pergunta que o apresenta.
2. O texto de uso do e-mail (consentimento informativo).
3. O link de detalhes.
4. O Continuar (da tela hospedeira) continua sendo a ação principal.

---

## States & Variants

| Estado | Comportamento |
|---|---|
| Padrão | Faixa completa (96 px) com botão e link de detalhes. O botão é habilitado. |
| Depois do clique | O botão vira "Abrir o formulário de novo"; o texto troca para "Abrimos o formulário em outra aba. Quando terminar, volte aqui."; a linha de ação vira "[Abrir o formulário de novo] [Copiar link] [Abrir]" (o link de detalhes sai) pelo resto da sessão, sem precisar detectar o bloqueio. |
| Já clicou, nos balanços seguintes | A faixa recolhe para uma linha de 40 px: "Lista de interesse: formulário já aberto · [Abrir de novo]". Libera 56 px para o Balanço e evita insistir. Nos Resultados volta à faixa completa. |
| Aba bloqueada pelo navegador | O fallback já está na linha de ação: "Copiar link" (copia para a área de transferência) e "Abrir" (tenta de novo). |
| Cópia indisponível | "Copiar link" mostra a URL em texto (12 px, truncada com "…") e a nota "copie manualmente". |
| Cópia feita | O botão mostra "Link copiado" por 2 s. |
| URL do formulário não configurada | A faixa não aparece (ausência tratada como nula, sem erro visível); o build de desenvolvimento registra o aviso. |
| Telemetria ligada | O link sai com os parâmetros de origem (`src=demo`, `from=balanco_d1` etc.) e o clique gera o evento `wishlist_clicked`. |
| Telemetria desligada | O link sai **sem** parâmetros e nenhum evento é enviado. O botão funciona igual. |
| Retrato | O aviso "gire o celular" (P4) cobre tudo. |
| Aba do formulário aberta | O jogo continua na aba original, pausado em segundo plano (P4); o Balanço não tem nada rodando, então nada muda ao voltar. |
| Link de detalhes aberto | Modal informativo (o mesmo da tela inicial, P13) com o texto de privacidade; Fechar ou Esc voltam. |

**Carregamento e erro:** não há carregamento. O único erro possível é o navegador bloquear a aba, e o fallback visível depois do clique cobre isso. Falha de telemetria é silenciosa.

---

## Interaction Map

Convenção: ação no `pointerdown` (P2), exceto abrir a aba: em toque o botão, "Abrir o formulário de novo" e "Abrir" agem no `pointerup` (ou `click`), porque o navegador só permite aba nova dentro de um gesto de ativação e o `pointerdown` de toque não conta (exceção do P2). **O botão abre a aba no próprio gesto** (o navegador só permite aba nova se vier direto de um gesto) e não pede confirmação, porque abrir um formulário é reversível.

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Quero saber do jogo | Abre o formulário em aba nova | Enter ou Espaço (com foco) | Abre a URL (com parâmetros só se a telemetria está ligada) e dispara `wishlist_clicked` | O botão muda para "Abrir o formulário de novo"; o texto troca |
| Abrir o formulário de novo | Abre de novo | Enter ou Espaço | Idem, sem repetir a mensagem de agradecimento | n/a |
| Como usamos seu e-mail | Abre o modal informativo | Enter (com foco) | Mostra o texto de privacidade | Modal (P13) |
| Copiar link | Copia a URL | Enter (com foco) | Cópia para a área de transferência | "Link copiado" por 2 s; ou a URL em texto |
| Abrir (fallback) | Tenta abrir de novo | Enter (com foco) | Idem ao botão | n/a |
| Fechar (no modal) | Fecha | Esc ou Enter | Volta ao Balanço ou Resultados | n/a |

**Ordem de foco (Tab):** conteúdo da tela hospedeira, depois "Quero saber do jogo" (ou "Abrir o formulário de novo"), "Como usamos seu e-mail" (só antes do clique), "Copiar link" e "Abrir" (só depois) e, por último, o Continuar da tela hospedeira.

**Pontos de atenção:** o recolhimento em 40 px depois do clique é proposta de UX (evita insistir a cada dia); os parâmetros de origem só vão com a telemetria ligada, para não contar o clique de quem optou por não enviar dados; sem parâmetros, a origem pode ser medida do lado do formulário (por exemplo, um campo oculto), o que fica fora desta spec.

---

## Data Requirements

| Dado | Dono | Componente faz | Nota |
|---|---|---|---|
| URL do formulário externo | Configuração (`config.js`) | lê | Sem URL, a faixa não aparece |
| Origem do componente (`balanco_d1` a `balanco_d5`, `resultados`) | Tela hospedeira | lê | Só entra no link se a telemetria está ligada |
| Escolha de enviar dados de uso | Telemetria (tela inicial) | lê | Define se o link leva parâmetros e se o evento sai |
| Já clicou nesta sessão | Sessão (jogo) | lê e escreve | Em memória; define a faixa completa ou recolhida |
| Dia atual | Expediente | lê | Para saber de que Balanço vem |
| Texto de consentimento e de detalhes | Conteúdo jurídico | lê | Vem de arquivo de strings; o texto final é externo à spec |

**Atualização:** o componente lê tudo ao aparecer (na entrada do Balanço ou dos Resultados); muda só quando o jogador clica (recolhe) ou copia o link, nunca por polling.
**Nulo:** sem URL, nada aparece; sem origem, o link sai sem parâmetro de origem; sem suporte a cópia, mostra a URL em texto.

Regra: o jogo não recebe nem guarda dado do formulário (nome, e-mail). O jogo só sabe se o jogador clicou e, com a telemetria ligada, de que tela.

---

## Events Fired

Telemetria da demo (snake_case, passado). Só sai se "Enviar dados de uso" estiver ligado.

| Evento | Quando | Dados |
|---|---|---|
| `wishlist_clicked` | clique em "Quero saber do jogo" (a 1ª vez) | origem, dia |
| `wishlist_reopened` | "Abrir o formulário de novo" ou "Abrir" (fallback) | origem |
| `wishlist_link_copied` | "Copiar link" | origem |
| `wishlist_details_opened` | "Como usamos seu e-mail" | origem |

**Sem evento:** Fechar o modal, o recolhimento da faixa. Nenhum evento dispara efeito de jogo. O critério de tração ("10% ou mais de quem termina o Dia 1") usa `wishlist_clicked` com `demo_started` e o fim do Dia 1, e só conta quem deixou a telemetria ligada; o brief precisa registrar que a taxa é medida sobre esse grupo. A lista final é do spike e do `analytics-engineer`.

---

## Transitions & Animations

Valores provisórios, ajustáveis no `config.js`.

| Momento | Efeito | Duração |
|---|---|---|
| A faixa aparecer | Entra pronta, junto com o resto do Balanço | 0 |
| Toque no botão | Realce no mesmo quadro; a aba abre no próprio toque | 1 quadro |
| Botão muda para "Abrir o formulário de novo" | Troca de texto no mesmo quadro | 1 quadro |
| Faixa recolhe (balanços seguintes) | Já nasce recolhida, sem animação | 0 |
| "Link copiado" | Aparece e some sozinho | 2 s |
| Modal de detalhes | Aparece e fecha instantâneo | 0 |

Com `prefers-reduced-motion`: nada muda (não há animação obrigatória). Nenhuma animação bloqueia a entrada.

---

## Input Method Completeness Checklist

| Verificação | Estado | Nota |
|---|---|---|
| Toda ação alcançável só por toque | Sim | Botão, link de detalhes, Copiar, Abrir e Fechar têm alvo ≥ 40×40 |
| Toda ação alcançável só por mouse | Sim | Mesmos alvos |
| Toda ação alcançável só por teclado | Sim | Tab, Enter, Espaço e Esc |
| Nenhuma informação só em hover | Sim | Os textos e estados são fixos |
| Nenhum gesto exclusivo de toque | Sim | Só toque simples; `touch-action: none` |
| Confirmação contra toque errado | Não se aplica | Abrir o formulário é reversível, então não há confirmação (decisão desta spec) |
| Foco visível para teclado | Sim | Contorno de 2 px |
| Gamepad | Não | Fora do escopo da demo (`Gamepad Support: None`) |
| Funciona em retrato | Não | O aviso "gire o celular" (P4) cobre a tela |

---

## Accessibility

Nível comprometido em `design/accessibility-requirements.md`: Basic + 3 extras (movimento reduzido, alvos de 40 px, confirmação sem pressa). Esta seção registra o que o componente garante; ele não tem som nem brilho.

- **Texto:** título, texto de apresentação, botão e link em 12 px lógicos (P3). Contraste mínimo 4,5:1, com as cores da art bible (ainda inexistente).
- **Cor nunca é o único sinal:** o estado "já aberto" é texto e o botão muda de rótulo; a faixa recolhida é uma linha de texto.
- **Alvos:** 40×40 lógicos no mínimo, com 8 px entre o botão e o link.
- **Movimento:** não há animação obrigatória.
- **Sem tempo:** a única temporização é o aviso informativo de 2 s ("Link copiado").
- **Privacidade e consentimento:** o texto de uso do e-mail fica visível antes do clique, e o aceite final é no formulário externo. Quem desliga a telemetria não perde o acesso ao botão.
- **Aba nova:** abrir uma aba é anunciado no texto ("em outra aba") para quem não percebe a mudança.
- **Não coberto:** leitor de tela (canvas) e remapeamento de teclas, registrados em Known Intentional Limitations do documento de acessibilidade.

---

## Localization Considerations

- Idioma da demo: pt-BR, textos em arquivo de strings (chave → texto), nunca dentro da tela.
- Chaves próprias: "Quer jogar o jogo completo?", "QUERO SABER DO JOGO", "Como usamos seu e-mail", "Abrimos o formulário em outra aba…", "Abrir o formulário de novo", "Copiar link", "Link copiado", "Abrir", o texto de apresentação de 2 linhas e o texto recolhido.
- Limites de caracteres (P3, com 40% de margem): botão principal 20 ("QUERO SABER DO JOGO" tem 19 e cabe; a largura de 280 px comporta até 40); texto de apresentação 60 por linha, 2 linhas; link de detalhes 22.
- "Wishlist" é jargão em inglês; o texto em pt-BR usa "lista de interesse".
- O formulário externo tem seu próprio idioma; o link pode levar o código do idioma do jogo.
- Outro idioma só troca o arquivo de strings.

---

## Acceptance Criteria

1. **GIVEN** o Balanço do Dia 1 (ou posterior) ou os Resultados, **WHEN** a tela abre, **THEN** a faixa de pré-wishlist aparece acima do Continuar, com o título, o texto de 2 linhas, o botão "QUERO SABER DO JOGO" e o link "Como usamos seu e-mail".
2. **GIVEN** qualquer momento antes do fim do Dia 1, **WHEN** o jogador está no jogo, **THEN** a faixa não aparece em nenhuma tela.
3. **GIVEN** a faixa visível, **WHEN** o jogador toca ou clica no botão, **THEN** uma aba nova abre o formulário no mesmo toque, sem bloqueio do navegador, e o jogo continua na aba original.
4. **GIVEN** o clique feito, **WHEN** a faixa se atualiza, **THEN** o botão vira "Abrir o formulário de novo", o texto confirma que o formulário abriu em outra aba, a linha de ação mostra "Copiar link" e "Abrir" ao lado e o link "Como usamos seu e-mail" some.
5. **GIVEN** a telemetria ligada, **WHEN** o jogador clica, **THEN** o link leva `src=demo` e `from=balanco_d1` a `balanco_d5` (ou `from=resultados`) e o evento `wishlist_clicked` é enviado; **GIVEN** a telemetria desligada, **THEN** o link vai sem parâmetros e nenhum evento sai.
6. **GIVEN** o clique feito e o navegador bloqueando a aba, **WHEN** o jogador toca "Abrir" ou "Copiar link", **THEN** o formulário abre ou o link é copiado com o aviso "Link copiado" por 2 s.
7. **GIVEN** a cópia indisponível, **WHEN** o jogador toca "Copiar link", **THEN** a URL aparece em texto com a nota "copie manualmente".
8. **GIVEN** que o jogador já clicou num dia anterior, **WHEN** abre um Balanço seguinte, **THEN** a faixa aparece recolhida numa linha de 40 px, com "Abrir de novo"; nos Resultados volta à faixa completa.
9. **GIVEN** a URL do formulário não configurada, **WHEN** o Balanço abre, **THEN** a faixa não aparece e nenhuma mensagem de erro é mostrada ao jogador.
10. **GIVEN** a faixa antes do clique, com o link "Como usamos seu e-mail", **WHEN** o jogador o aciona, **THEN** o modal informativo abre por cima, e Fechar ou Esc voltam sem mudar nada.
11. **GIVEN** a faixa visível, **WHEN** o jogador toca no Continuar, **THEN** a tela avança normalmente; a faixa nunca bloqueia o fluxo.
12. **GIVEN** uma tela de 844×390 em paisagem, **WHEN** a faixa aparece, **THEN** nenhum controle fica cortado e todo alvo mede ao menos 40×40 lógicos.
13. **GIVEN** uma tela de 844×340, **WHEN** a faixa aparece, **THEN** nenhum controle fica cortado e todo alvo mede ao menos 40 lógicos (≈ 37 CSS px).
14. **GIVEN** qualquer controle da faixa, **WHEN** o jogador toca, **THEN** a resposta visual aparece em até 1 quadro (meta; medida no spike).
15. **GIVEN** um teclado, **WHEN** o jogador percorre com Tab, **THEN** a ordem é o conteúdo da tela, o botão (ou "Abrir o formulário de novo"), o link de detalhes antes do clique ou "Copiar link" e "Abrir" depois, e o Continuar.
16. **GIVEN** um celular em retrato, **WHEN** o Balanço está aberto, **THEN** aparece o aviso "gire o celular" e a faixa não responde.

**Evidência (UI, BLOCKING):** screenshots retidos em `production/qa/evidence/` da faixa completa, depois do clique (com fallback), recolhida nos balanços seguintes, com o modal de detalhes, e em retrato com o aviso.

---

## Open Questions

| # | Pergunta | Dono | Resolver até |
|---|---|---|---|
| 1 | Qual é a URL do formulário externo, e qual ferramenta o hospeda? Define parâmetros de origem e o campo oculto | Brief | Antes de publicar |
| 2 | O texto da faixa e do modal de detalhes precisa de revisão jurídica (LGPD); o aceite final é o do formulário | Brief + jurídico | Antes de publicar |
| 3 | A abertura da aba pelo `OS.shell_open` do Godot, disparada no `pointerup`, funciona no toque, no iPhone Safari e no Android Chrome? Confirmar também que o `pointerdown` de toque seria bloqueado | Spike | Spike em aparelho |
| 4 | A taxa "10% de quem termina o Dia 1" só vale para quem deixou a telemetria ligada: registrar no brief | Brief | Antes do teste com jogadores |
| 5 | Recolher a faixa depois do clique (proposta de UX): manter ou mostrar a faixa completa todo dia? | UX | Teste com jogadores |
| 6 | Reserva de 96 px no Balanço e nos Resultados: essas telas ainda não têm spec | UX | Quando o Balanço ganhar spec |
| 7 | Nível de acessibilidade do projeto (`/ux-design accessibility`) | UX | Pré-produção |
| 8 | Telemetria: lista final de eventos e campo oculto de origem no formulário | Analytics + brief | Spike |
| 9 | O navegador do celular pode descartar a aba do jogo em segundo plano; sem save, o jogador volta ao Dia 1. Testar no spike; alternativa: abrir o formulário na mesma aba com aviso | Spike + UX | Spike em aparelho |
