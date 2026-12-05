# UX Spec: Balanço e Resultados

> **Status**: In Review
> **Author**: user + ux-designer
> **Last Updated**: 2026-12-05
> **Journey Phase(s)**: Fim do dia (Balanço) e fim dos 5 dias (Resultados); jornada não documentada
> **Platform Target**: Web (desktop e celular em paisagem); toque e mouse iguais, teclado como atalho
> **Template**: UX Spec

---

## Purpose & Player Need

O Balanço fecha o dia e responde, em poucos segundos, se o dia passou, quanto sobrou e o que a Empresa diz. Os Resultados fecham o ciclo de 5 dias e deixam recomeçar. Nos dois, a faixa de pré-wishlist convida quem gostou, sem competir com o Continuar.

- **Necessidade:** saber se cumpriu as três metas e o que muda amanhã, sem ler tabela longa.
- **Falha da tela:** o jogador não percebe qual meta falhou; o texto da Empresa vira parede de texto; a faixa de pré-wishlist parece anúncio e empurra o Continuar para fora da tela; ou o recomeço apaga as escolhas de som e dados.

---

## Player Context on Arrival

- **Balanço:** acabou de bater ponto (ou encerrou incompleto). O dia já está fechado e não há volta. O estado emocional vai de alívio (cumpriu) a frustração (advertência). É o momento de menos pressão do jogo e, no Dia 1, o primeiro em que o jogador vê a pré-wishlist.
- **Resultados:** concluiu os 5 dias. É o pico de satisfação e o último contato com a demo.
- Em celular em paisagem, sem teclado, com a barra do navegador visível.

---

## Navigation Position

- Balanço: depois da Confirmação de ponto (Terminal); é a raiz do fluxo de fim de dia, sem Voltar, porque o dia já fechou.
- Resultados: depois do Balanço do Dia 5; é o fim do ciclo.
- Profundidade: 1 nível cada. O modal de detalhes da pré-wishlist abre por cima.
- Na moldura P5, a barra de status mostra "Balanço · Dia N" (ou "Resultados") sem Voltar.

---

## Entry & Exit Points

| Entrada | Origem | Dado levado |
|---|---|---|
| Balanço | Bater ponto, confirmado | dia, caixa, empréstimo do dia, metas, advertência, falta, comentário do RH |
| Balanço | Encerrar incompleto, confirmado | idem, com o registro de encerramento incompleto |
| Balanço "Demissão recomendada" | Dia 6+ com verba inconclusiva | **Fora da demo** (o ciclo acaba no Dia 5); descrita na spec como variante inalcançável |
| Resultados | Continuar do Balanço do Dia 5 | histórico do ciclo (rodadas, empréstimos, advertências, dias refeitos, falta) |

| Saída | Destino | Condição |
|---|---|---|
| Continuar (Dia 1 a 4) | Pátio, dia seguinte | sempre; estoque persiste, corpo e criatura em espera são recolhidos |
| Continuar (Dia 5) | Resultados | sempre |
| Recomeçar (na demissão) | Pátio, mesmo dia refeito | só na variante da demissão |
| Recomeçar (Resultados) | Tela inicial | sempre; as escolhas de som e dados da sessão continuam |
| Pré-wishlist | Formulário externo, aba nova | ver `pre-wishlist.md` |

Diferença do protótipo: ao recomeçar nos Resultados, o protótipo vai direto ao jogo; esta spec manda para a Tela inicial, como a spec da Tela inicial já prevê.

---

## Layout Specification

### ASCII Wireframe

**As contas do Balanço (12 px, linhas de 16 px):** bloco superior em duas colunas, 64 px (3 metas à esquerda, 4 números à direita); mensagem de advertência ou encerramento incompleto, 16 px; texto da Empresa, 2 linhas, 28 px (pior caso, com a falta registrada, cerca de 105 caracteres em 2 linhas de 60); comentário do RH, 2 linhas, 28 px (o maior texto normal tem 98 caracteres); linha de nova mensagem do colega (só quando chega), 16 px; margens e espaços, cerca de 20 px. Total ≈ 172 px contra os 184 px que a faixa deixa (12 px de folga); com a faixa recolhida sobram 240 px. **Todas as coordenadas y abaixo são do conteúdo (0 a 280, depois da barra de status de 40 px).**

```text
BALANÇO (640×360, moldura P5)
┌ barra de status (40) ─ Balanço · Dia 2 ──────────────────────────┐
│ (sem Voltar: o dia já fechou)                                    │
├ conteúdo 280 ────────────────────────────────────────────────────┤
│ ✓ Cobrir o budget              Caixa no fechamento        120    │ y 8
│ ✓ Cota de produção (5/5)       Budget do dia              100    │
│ ✗ Meta de resultado (≥ 30)     Empréstimo recebido         50    │
│                                Resultado do dia           −30    │ y 56–72
│ Advertência: oportunidade de desenvolvimento.                    │ y 80
│ A Empresa recolhe a sobra e o estoque. Falta de 30 registrada    │ y 100
│ e coberta pela Empresa no budget de amanhã.                      │
│ RH: Sua atuação de hoje abriu novas oportunidades de             │ y 132
│ desenvolvimento. A Empresa não cobrará por elas.                 │
│ Nova mensagem do colega no terminal.                             │ y 164
│ ┌ faixa de pré-wishlist (96) ─────────────────────────────────┐  │ y 184–280
│ │ Quer jogar o jogo completo? ...  [QUERO SABER DO JOGO]      │  │
│ └─────────────────────────────────────────────────────────────┘  │
├ barra de ações (40) ─────────────────────────────────────────────┤
│              [        CONTINUAR (próximo dia)        ]           │
└──────────────────────────────────────────────────────────────────┘

RESULTADOS (mesma moldura; barra de status "Resultados")
│ Ciclo de avaliação concluído (título 20 px)                      │ y 8
│ N dias de expediente concluídos (N vem do config.js)             │ y 40
│ Rodadas vencidas: 18   perdidas: 7     Dias refeitos: 0          │ y 64–112
│ Empréstimos: 2   Advertências: 1       Falta coberta: 30         │
│ Encerramentos incompletos: 0                                     │
│ A Empresa agradece o seu período. Considere-se remunerado.       │ y 120
│ ┌ faixa de pré-wishlist (96, completa) ───────────────────────┐  │ y 184–280
│ └─────────────────────────────────────────────────────────────┘  │
│              [        RECOMEÇAR        ]                         │ barra de ações
```


### Layout Zones

- **Barra de status (40 px):** variante do P5, com título e dia no lugar de saldo, rodada e luz de verba, e **sem Voltar** nas duas telas, porque o dia já fechou. Registrada como variante do P5 em `interaction-patterns.md`.
- **Bloco de metas e números (y 8–72):** metas à esquerda (✓ ou ✗ mais texto), números à direita (rótulo à esquerda, valor alinhado à direita; o resultado negativo leva sinal "−"). Estado nunca só por cor.
- **Mensagens (y 80–180):** advertência ou encerramento incompleto, texto da Empresa, comentário do RH e, só quando o colega mandou mensagem, a linha "Nova mensagem do colega no terminal." (12 px, y 164–180).
- **Faixa de pré-wishlist (y 184–280):** 96 px completa, ou 40 px recolhida nos balanços seguintes (então o texto sobe e sobram 56 px de respiro). Nos Resultados, sempre completa.
- **Barra de ações (40 px):** um botão grande: Continuar (Balanço, com o rótulo "Próximo dia" ou "Encerrar o ciclo" no Dia 5), "Recomeçar" nos Resultados, "Recomeçar o dia" na variante da demissão.
- **Demissão recomendada (fora da demo):** substitui o bloco de metas pelo texto longo do RH (160 caracteres, em 3 linhas) e sem faixa de pré-wishlist.

### Component Inventory

| Componente | Padrão | Nota |
|---|---|---|
| Moldura (status, conteúdo, ações) | P5 | Sem Voltar |
| Linha de meta (✓ ou ✗, texto) | P3 | Novo padrão simples: marca e texto; sinalizado para a biblioteca |
| Linha de número (rótulo e valor) | P3 | Valor negativo com "−" |
| Texto da Empresa e comentário do RH | P3 | 2 linhas de 60 caracteres |
| Faixa de pré-wishlist | P2, P13 | Ver `pre-wishlist.md`; completa ou recolhida |
| Botão Continuar ou Recomeçar | P2, P5 | 40 px; único destaque na barra de ações |

### Information Hierarchy

1. Continuar ou Recomeçar.
2. As 3 metas (cumpriu ou não).
3. O resultado do dia.
4. O comentário do RH e o texto da Empresa.
5. A faixa de pré-wishlist (secundária ao Continuar).

---

## States & Variants

| Estado | Comportamento |
|---|---|
| Balanço padrão (3 metas cumpridas) | ✓ nas três; o comentário do RH é o elogio ou a frase neutra. Continuar com o foco. |
| Meta falhada | ✗ com o texto da meta; a "Falta de N" aparece junto do texto da Empresa. Se o budget não foi coberto, mostra "Advertência: oportunidade de desenvolvimento." |
| Encerramento incompleto | Aparece "Encerramento incompleto registrado." no lugar da advertência; as metas seguem a conta do dia. |
| Dia 1 a 4 | O botão diz "Próximo dia". |
| Dia 5 | O botão diz "Encerrar o ciclo"; leva aos Resultados. |
| Faixa completa (96 px) | Dia 1 em diante, com URL e sem clique anterior (spec do pré-wishlist). |
| Faixa recolhida (40 px) | Já clicou antes: uma linha "Lista de interesse: formulário já aberto · Abrir de novo"; o texto sobe e sobra respiro. |
| Sem URL do formulário | A faixa não aparece e o conteúdo ganha 96 px de respiro. |
| Resultados | Faixa sempre completa (nunca recolhida); botão "Recomeçar". |
| Demissão recomendada | **Fora da demo** (só do Dia 6 em diante). Texto longo do RH no lugar das metas, sem faixa de pré-wishlist, botão "Recomeçar o dia" que volta ao mesmo dia refeito. |
| Dado nulo | Sem comentário do RH, a linha some; sem empréstimo no dia, o valor é 0; sem mensagem nova do colega, a linha de aviso some; **no Dia 5 a linha nunca aparece**, porque o ciclo termina e a mensagem não seria lida. |
| Mensagem nova do colega | O GDD do terminal entrega e-mail como parte do balanço (no máximo 1 por dia). O Balanço mostra "Nova mensagem do colega no terminal."; o ícone de e-mails ganha o ponto ● no terminal do dia seguinte. |
| Retrato | O aviso "gire o celular" (P4) cobre tudo; nada anda enquanto isso, porque a tela não tem tempo correndo. |
| Guarda de entrada | Nos primeiros 400 ms (provisório) o botão Continuar ignora entrada, para o toque ou a tecla que confirmou "Bater ponto" não pular o Balanço. |

**Carregamento e erro:** não há carregamento. Não há erro de sistema: se faltar dado, vale a regra de dado nulo acima.

---

## Interaction Map

Convenção: ação no `pointerdown` (P2), exceto a pré-wishlist (abrir aba no `pointerup`, exceção do P2, ver `pre-wishlist.md`). Não há Voltar, porque o dia já fechou. **Esc não faz nada** nas duas telas (exceto fechar o modal de detalhes). Nenhuma ação pede confirmação: o dia já foi confirmado antes, e nos Resultados o ciclo já terminou.

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Próximo dia (Dia 1 a 4) | Avança | Enter, Espaço ou E | O corpo ou criatura em espera é recolhido, o estoque persiste e abre o Pátio no dia seguinte | Troca instantânea |
| Encerrar o ciclo (Dia 5) | Avança | Enter, Espaço ou E | Abre os Resultados | Troca instantânea |
| Recomeçar (Resultados) | Reinicia | Enter, Espaço ou E | Zera o ciclo e abre a Tela inicial; as escolhas de som e dados continuam | Troca instantânea |
| Recomeçar o dia (demissão, fora da demo) | Refaz | Enter, Espaço ou E | Restaura o instantâneo do início do dia (estoque e níveis) e abre o Pátio | Troca instantânea |
| Quero saber do jogo e demais controles da faixa | ver `pre-wishlist.md` | Enter ou Espaço | Abre o formulário em aba nova | Ver spec do pré-wishlist |

**Ordem de foco:** foco inicial no botão principal (Continuar ou Recomeçar), para o Enter avançar como no protótipo. Tab percorre a faixa (botão, link de detalhes ou "Copiar link" e "Abrir") e volta ao botão principal.

**Pontos de atenção:** a guarda de 400 ms é proposta de UX; o Recomeçar dos Resultados vai à Tela inicial, não direto ao jogo como no protótipo; a variante da demissão não existe na demo, e a spec a documenta para quando o ciclo passar de 5 dias.

---

## Data Requirements

| Dado | Dono | Tela faz | Nota |
|---|---|---|---|
| Dia, caixa no fechamento, budget do dia, empréstimo do dia, resultado | Expediente | lê | Calculados pelo Expediente ao fechar o dia; a tela não recalcula |
| Metas (cobrir o budget, cota, meta de resultado) e valores de referência (cota, meta de 30) | Expediente | lê | Valores vêm do `config.js`; a tela não os hardcoda |
| Tipo de fechamento (ponto, incompleto, demissão) | Expediente | lê | Define a mensagem e o botão |
| Advertência e falta coberta | Expediente | lê | Zero ou ausente: a linha some |
| Mensagem nova do colega (sim ou não) | Terminal (e-mails) | lê | Define a linha de aviso |
| Número de dias do ciclo | Configuração (`config.js`) | lê | Texto "N dias de expediente concluídos" |
| Comentário do RH | Expediente (índice e faixa) | lê | Texto escolhido pelo Expediente; vazio, a linha some. O índice em si só aparece em modo de desenvolvimento |
| Histórico do ciclo (rodadas vencidas e perdidas, empréstimos, advertências, incompletos, dias refeitos, falta) | Expediente | lê | Só nos Resultados |
| Já clicou na pré-wishlist | Sessão (jogo) | lê | Define faixa completa ou recolhida |
| URL do formulário, escolha de enviar dados | Configuração e Telemetria | lê | Ver `pre-wishlist.md` |
| Tipo de ponteiro e orientação | Navegador | lê | Decide dicas de teclado e o aviso de retrato |

**Atualização:** a tela lê tudo ao abrir e não muda enquanto está aberta, exceto a faixa de pré-wishlist (que recolhe ou mostra o fallback depois do clique).
**Nulo:** sem comentário do RH ou sem advertência, a linha some; sem empréstimo, o valor é 0; sem URL, a faixa não aparece.

Regra: a tela não escreve nenhum dado de jogo; quem avança o dia é o Expediente.

---

## Events Fired

Telemetria da demo (snake_case, passado). Só sai se "Enviar dados de uso" estiver ligado.

| Evento | Quando | Dados |
|---|---|---|
| `day_closed` | o Balanço abre | dia, tipo de fechamento, metas cumpridas (3 booleanos), resultado, advertência |
| `day_continued` | Próximo dia ou Encerrar o ciclo | dia, o que veio depois (próximo dia ou resultados) |
| `cycle_completed` | os Resultados abrem | rodadas vencidas e perdidas, dias refeitos, advertências |
| `cycle_restarted` | Recomeçar nos Resultados | n/a |

Os eventos da faixa de pré-wishlist estão em `pre-wishlist.md`. O critério de tração ("10% ou mais de quem termina o Dia 1") usa `day_closed` com `dia = 1` como denominador.

**Sem evento:** a guarda de 400 ms e o recolhimento da faixa. Nenhum evento dispara efeito de jogo. A lista final é do spike e do `analytics-engineer`.

---

## Transitions & Animations

Valores provisórios, ajustáveis no `config.js`.

| Momento | Efeito | Duração |
|---|---|---|
| Abrir o Balanço | Aparece pronto, sem animação de entrada | 0 |
| Continuar → Pátio ou Resultados | Troca instantânea | 0 |
| Realce de toque | Mesmo quadro do `pointerdown` | 1 quadro |
| Faixa de pré-wishlist | Entra pronta; recolhe sem animação | 0 |
| Guarda de entrada no Continuar | O botão aparece desabilitado e habilita sozinho | 400 ms |

Com `prefers-reduced-motion`: nada muda (não há animação). Nenhuma animação bloqueia a entrada.

---

## Input Method Completeness Checklist

| Verificação | Estado | Nota |
|---|---|---|
| Toda ação alcançável só por toque | Sim | Continuar, Recomeçar e a faixa têm alvo ≥ 40×40 |
| Toda ação alcançável só por mouse | Sim | Mesmos alvos |
| Toda ação alcançável só por teclado | Sim | Enter, Espaço, E, Tab |
| Nenhuma informação só em hover | Sim | Todo texto e estado é fixo |
| Nenhum gesto exclusivo de toque | Sim | Só toque simples; `touch-action: none` |
| Confirmação contra toque errado | Não se aplica | O dia já foi confirmado antes e nos Resultados o ciclo já acabou; a guarda de 400 ms evita pular o Balanço |
| Foco visível para teclado | Sim | Contorno de 2 px |
| Gamepad | Não | Fora do escopo da demo (`Gamepad Support: None`) |
| Funciona em retrato | Não | O aviso "gire o celular" (P4) cobre a tela |

---

## Accessibility

Nível comprometido em `design/accessibility-requirements.md`: Basic + 3 extras (movimento reduzido, alvos de 40 px, confirmação sem pressa).

- **Texto:** tudo em 12 px lógicos, exceto o título dos Resultados (20 px). Contraste mínimo de 4,5:1, com as cores da art bible (ainda inexistente).
- **Cor nunca é o único sinal:** as metas têm ✓ ou ✗ e o texto; o resultado negativo tem o sinal "−"; o estado da faixa é texto.
- **Alvos:** 40×40 lógicos no mínimo, com 4 px entre eles.
- **Movimento:** não há animação; a guarda de 400 ms é um estado do botão, não um movimento.
- **Sem pressa:** nenhum aviso desaparece sozinho; o botão principal fica disponível depois de 400 ms. O jogador lê o tempo que quiser.
- **Fotossensibilidade:** nenhum brilho nem piscada.
- **Som:** nenhum som obrigatório; a confirmação do botão tem backup visual.
- **Não coberto:** leitor de tela (canvas) e remapeamento de teclas, registrados em Known Intentional Limitations.

---

## Localization Considerations

- Idioma da demo: pt-BR, textos em arquivo de strings, nunca dentro da tela.
- **Chaves próprias:** "Balanço · Dia N", "Resultados", os rótulos das três metas, "Caixa no fechamento", "Budget do dia", "Empréstimo recebido", "Resultado do dia", "Advertência: oportunidade de desenvolvimento.", "Encerramento incompleto registrado.", o texto da Empresa e o da falta, o prefixo "RH:", os cinco textos do RH, "Próximo dia", "Encerrar o ciclo", "Recomeçar", "Recomeçar o dia", "Nova mensagem do colega no terminal." e o resumo dos Resultados.
- **Limites (P3, com 40% de margem):** botão 20 (os rótulos têm no máximo 17); rótulo de meta 28 (o maior tem 26); texto da Empresa e do RH, 60 por linha, 2 linhas (o pior caso tem 105 caracteres e cabe).
- O texto da demissão (160 caracteres, 3 linhas) fica no limite de 3 linhas e é conteúdo de narrativa.
- O RH e a Empresa são marca e entram na lista de tradução da Narrativa.

---

## Acceptance Criteria

1. **GIVEN** o Dia 1 fechado por "Bater ponto", **WHEN** o Balanço abre, **THEN** mostra o título "Balanço · Dia 1", as 3 metas com ✓ ou ✗, os 4 números, o texto da Empresa, o comentário do RH, a faixa de pré-wishlist e o botão "Próximo dia".
2. **GIVEN** uma meta falhada, **WHEN** o Balanço abre, **THEN** a meta mostra ✗ com o texto e a falta aparece em texto.
3. **GIVEN** o budget não coberto, **WHEN** o Balanço abre, **THEN** aparece "Advertência: oportunidade de desenvolvimento."
4. **GIVEN** o fechamento por "Encerrar incompleto", **WHEN** o Balanço abre, **THEN** aparece "Encerramento incompleto registrado."
5. **GIVEN** o Balanço do Dia 5, **WHEN** abre, **THEN** o botão diz "Encerrar o ciclo" e leva aos Resultados.
6. **GIVEN** o Balanço aberto há menos de 400 ms, **WHEN** o jogador toca Continuar, **THEN** nada acontece; depois disso o toque avança.
7. **GIVEN** o Balanço do Dia 1 a 4, **WHEN** o jogador toca "Próximo dia", **THEN** abre o Pátio no dia seguinte, com o estoque preservado e o corpo ou criatura em espera recolhido.
8. **GIVEN** a faixa de pré-wishlist clicada antes, **WHEN** abre um Balanço seguinte, **THEN** a faixa aparece recolhida em 40 px; nos Resultados volta à faixa completa.
9. **GIVEN** a URL do formulário não configurada, **WHEN** o Balanço abre, **THEN** a faixa não aparece e nenhum erro é mostrado.
10. **GIVEN** os Resultados, **WHEN** abrem, **THEN** mostram o título, o histórico do ciclo, a frase da Empresa, a faixa completa e o botão "Recomeçar".
11. **GIVEN** os Resultados, **WHEN** o jogador toca "Recomeçar", **THEN** abre a Tela inicial com as escolhas de som e dados da sessão preservadas.
12. **GIVEN** o Esc em qualquer das duas telas, **WHEN** o jogador o aperta, **THEN** nada acontece (exceto fechar o modal da pré-wishlist).
13. **GIVEN** uma tela de 844×390, **WHEN** o Balanço abre, **THEN** nenhum controle fica cortado e todo alvo mede ao menos 40×40 lógicos.
14. **GIVEN** uma tela de 844×340, **WHEN** o Balanço abre, **THEN** nenhum controle fica cortado e todo alvo mede ao menos 40 lógicos (≈ 37 CSS px).
15. **GIVEN** qualquer controle, **WHEN** o jogador toca, **THEN** a resposta visual aparece em até 1 quadro e a troca de tela em até 100 ms (meta; medida no spike).
16. **GIVEN** um teclado, **WHEN** o jogador percorre com Tab, **THEN** o foco inicial está no botão principal e a ordem segue a faixa e volta ao botão.
17. **GIVEN** um celular em retrato, **WHEN** o Balanço abre, **THEN** aparece o aviso "gire o celular" e os controles não respondem.

18. **GIVEN** um e-mail novo do colega entregue no balanço, **WHEN** o Balanço abre, **THEN** aparece a linha "Nova mensagem do colega no terminal."; sem mensagem nova, a linha não aparece; **no Balanço do Dia 5 a linha não aparece**, mesmo com mensagem entregue.

**Evidência (UI, BLOCKING):** screenshots retidos em `production/qa/evidence/` do Balanço (padrão, com advertência, incompleto, Dia 5), com a faixa completa e recolhida, dos Resultados, e em retrato com o aviso.

---

## Open Questions

| # | Pergunta | Dono | Resolver até |
|---|---|---|---|
| 1 | A "Demissão recomendada" é inalcançável na demo (só vale do Dia 6 em diante; o ciclo acaba no Dia 5). Manter a variante na spec ou tirar do GDD do terminal? | UX + design | Antes de implementar |
| 2 | Recomeçar nos Resultados vai à Tela inicial; o protótipo vai direto ao jogo. Confirmar no teste com jogadores | UX | Teste com jogadores |
| 3 | A guarda de 400 ms no Continuar é proposta; medir se atrapalha quem quer avançar rápido | UX | Spike |
| 4 | O texto longo da demissão (160 caracteres) cabe em 3 linhas só se não houver faixa de pré-wishlist | UX | Se a variante entrar |
| 5 | Os Resultados deveriam mostrar uma linha final com o tempo ou a pontuação do ciclo? Não há requisito hoje | Design | Pós-demo |
| 6 | Linha de meta (✓ ou ✗, texto) é padrão novo: registrar na biblioteca ou manter local | UX | Próxima revisão da biblioteca |
| 7 | Resultados recomeçando o ciclo: o `day_closed` do Dia 1 se repete na 2ª partida; contar só a 1ª sessão no critério dos 10%? | Analytics + brief | Spike |
| 8 | Não há spec de HUD, toast nem depósito; o Balanço mostra a cota, mas o HUD do pátio ainda não | UX | Quando o HUD ganhar spec |
