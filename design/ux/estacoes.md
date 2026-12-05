# UX Spec: Estações (Junção, Ressurreição, Armamento, Alquimia)

> **Status**: In Review
> **Author**: user + ux-designer
> **Last Updated**: 2026-12-05
> **Journey Phase(s)**: Produção: montar, reanimar, equipar e fabricar entre as rodadas
> **Platform Target**: Web (desktop e celular em paisagem); toque e mouse iguais, teclado como atalho
> **Template**: UX Spec

---

## Purpose & Player Need

As estações são onde o jogador monta a criatura entre as rodadas: a Junção monta o corpo, a Ressurreição o reanima com uma runa, o Armamento equipa e a Alquimia fabrica poções para a luta.

- **Necessidade:** montar uma build que responda à onda, rápido e sem punição. Escolher e encaixar é imediato; o planejamento é a graça.
- **Falha da tela:** o jogador não entende por que não consegue montar, perde um item por toque errado, ou a linha de produção parece lenta.

---

## Player Context on Arrival

- Chega depois de ver a onda (dossiê) e comprar insumos no terminal, ou direto do pátio.
- Junção e Ressurreição desde o Dia 1; Armamento no Dia 2; Alquimia no Dia 3. Cada liberação vem por e-mail e por uma caixa nova no pátio.
- Há um corpo ou criatura em espera por vez.

---

## Navigation Position

- Pátio → estação: o goblin anda até lá e a tela abre, cheia, consumindo a entrada. O terminal não abre com uma estação aberta.
- Ordem natural: Junção → Ressurreição → Armamento → Arena. A Alquimia é paralela e produz para a Arena.
- Profundidade: 1 nível (pátio → estação). A lista de estoque de um encaixe (P8) é um painel dentro da tela, não outra tela.

---

## Entry & Exit Points

| Entrada | Origem | Dado levado |
|---|---|---|
| Toque ou clique na estação (o goblin chega) | Pátio | nível da estação, estoque, corpo ou criatura em espera |

| Saída | Destino | Condição |
|---|---|---|
| Voltar (40×40) ou Esc | Pátio | sempre; nada é consumido sem confirmação |
| Montar → minigame → resultado | Pátio | o corpo montado fica em espera |
| Reanimar → minigame → resultado | Pátio | a criatura pronta fica em espera |
| Equipar o último encaixe livre | Pátio | a tela fecha sozinha ao preencher (regra do Armamento) |
| Fabricar | continua na tela | pode fabricar de novo; Voltar sai |

---

## Layout Specification

### ASCII Wireframe

Todas as telas usam a moldura P5: barra de estado 40 px, conteúdo 280 px, barra de ações 40 px.

```text
JUNÇÃO (principal)
│ ◄ Verba 120 · Rodada 2/5                                       │
│ ┌ encaixes (40 px) ───────┐ ┌ prévia ───────┐ ┌ status ──────┐ │
│ │[ ] Torso   Torso Remend.│ │               │ │ Vida    60   │ │
│ │[ ] Braços  nenhuma      │ │  criatura     │ │ Força    5   │ │
│ │[ ] Pernas  nenhuma      │ │  (camadas)    │ │ Resist.  2   │ │
│ │[ ] Cabeça  nenhuma      │ │               │ │ Passivas:    │ │
│ │[ ] Sobres. nenhuma      │ │               │ │  ...         │ │
│ │[ ] 2º sobressalente (N2)│ └───────────────┘ └──────────────┘ │
│ falta torso   (motivo P7)                                      │
│ [Montar]                                                       │

JUNÇÃO (encaixe tocado: a lista de estoque ocupa o lugar da prévia e do status)
│ ┌ encaixes ───────────────┐ ┌ estoque do encaixe (P6, 5 linhas) ┐
│ │[x] Braços  ◄ selecionado│ │ Braço Longo  Vida+0 Força+2   ×2  │
│ │ ...                     │ │ Braço Curto  ...              ×1  │
│ └─────────────────────────┘ │ nenhuma (esvazia)           ▲ ▼   │
│                             └───────────────────────────────────┘

MINIGAME (Junção e Ressurreição)
│ ◄ ...                                                          │
│            "Toque na zona!"                                    │
│   ┌───────────────[ zona ]──────────────┐                      │
│   │ ▌ marcador →                        │  (toda a área é toque)│
│   └─────────────────────────────────────┘                      │
│ resultado: ótimo / bom / normal                                │
│ [Pular]                                                        │

RESSURREIÇÃO
│ ┌ corpo montado (prévia) ─┐ ┌ runa ────────────────────────────┐ │
│ │                         │ │ [ ] Runa  Fogo                   │ │
│ │  corpo + status         │ │ Tipo: fogo · Habilidade: turno 1 │ │
│ │                         │ │ Retorno ×1,0                     │ │
│ └─────────────────────────┘ │ Eficácia contra a onda:          │ │
│                             │ Caçador ▲ eficaz · Caçador ● ... │ │
│                             └──────────────────────────────────┘ │
│ falta runa                                                      │
│ [Reanimar]                                                      │

ARMAMENTO
│ ┌ criatura + encaixes ────┐ ┌ equipamentos em estoque (P6) ────┐ │
│ │ [ ] Encaixe 1  Lâmina   │ │ Lâmina Enferrujada  +3 Força ×1  │ │
│ │ [ ] Encaixe 2 (N2)      │ │ Placa de Ferro      +30 Vida ×2  │ │
│ │ status: Vida 90 Força 8 │ │ nenhum                     ▲ ▼   │ │
│ └─────────────────────────┘ └──────────────────────────────────┘ │
│ Próximo nível (N2): segundo encaixe                             │
│ a criatura já está equipada   (motivo)                          │
│ [Equipar]                                                       │

ALQUIMIA
│ ┌ receitas (3 linhas de 40) ───────┐ ┌ detalhe ──────────────────┐ │
│ │ Tônico de Reparo   2 Pó de Osso  │ │ Cura 40 de Vida na hora   │ │
│ │ Elixir de Ferro    1 Pó + 1 Bile │ │ Ingredientes em estoque:  │ │
│ │ Frasco de Fúria    2 Bile        │ │  Pó de Osso 4 · Bile 1    │ │
│ └──────────────────────────────────┘ │ Poções em estoque: 1      │ │
│ falta 1 Bile Cinzenta  (motivo)      └───────────────────────────┘ │
│ [Fabricar]                                                      │
```

### Layout Zones

- **Barra de estado (40 px):** Voltar 40×40, verba, rodada. Sem pontos de melhoria (ficam na Manutenção, no terminal).
- **Conteúdo (280 px):** à esquerda encaixes ou lista; à direita detalhe e pré-visualização. Texto de decisão (nomes de peça, status, motivos) em 12 px; rótulos como "Torso" em 8 px.
- **Linha de motivo (P7)** acima da barra de ações. **Barra de ações:** um botão grande (Montar, Reanimar, Equipar, Fabricar); no minigame, Pular.
- **Junção:** 5 encaixes de 40 px em coluna; o 6º (2º sobressalente) só existe com a Junção no N2. Tocar um encaixe troca a prévia e o status pela lista de estoque dele; tocar uma linha preenche e a linha "nenhuma" esvazia.
- **Ressurreição:** o corpo é só leitura (a prévia); o único encaixe é a runa.
- **Armamento:** 1 encaixe (2 no N2). A linha "Próximo nível" mostra o benefício do nível seguinte e some no N3.
- **Decisões de layout:** a lista de estoque substitui a prévia em vez de abrir um modal, para não esconder o motivo e o botão de ação; listas mostram 5 linhas, pois o painel de detalhe divide a altura; na Ressurreição o corpo não é interativo.

### Component Inventory

| Componente | Padrão | Onde |
|---|---|---|
| Encaixe 40×40 com nome da peça | P8 | Junção, Ressurreição, Armamento |
| Lista de estoque (5 linhas) | P6 | Junção, Ressurreição, Armamento, Alquimia |
| Pré-visualização da criatura em camadas | P8 | Junção, Ressurreição, Armamento |
| Soma de Vida, Força, Resistência e passivas | P8 | Junção, Armamento |
| Cartões de eficácia (ícone + texto, por inimigo) | P8, P3 | Ressurreição |
| Barra de minigame, área de toque inteira, Pular | P9 | Junção, Ressurreição |
| Botão de ação + linha de motivo | P7 | todas |

### Information Hierarchy

1. O resultado da montagem (status somados, eficácia contra a onda) ao lado da escolha.
2. O motivo de qualquer botão desabilitado ("falta torso", "falta runa", "a criatura já está equipada", "falta 1 Bile Cinzenta").
3. O que a escolha custa (estoque restante, ingredientes).
4. A dica de próximo nível, em 8 px (informação secundária).

---

## States & Variants

**Junção**

| Estado | Comportamento |
|---|---|
| Sem corpo em espera | Encaixes editáveis; "Montar" habilitado só com torso escolhido. |
| Sem torso | "Montar" desabilitado: "falta torso". Nada é consumido. |
| Torso escolhido | Prévia e status somados atualizam no mesmo quadro a cada encaixe preenchido. Tocar o encaixe cheio ou a linha "nenhuma" esvazia. |
| Corpo ou criatura já em espera | A tela mostra o corpo em espera (só leitura) e "Montar" fica desabilitado: "já há um corpo em espera". |
| Encaixe sem estoque | A lista do encaixe mostra só "nenhuma". |
| Peça some do estoque com a tela aberta | O encaixe volta a "nenhuma" (ou à próxima disponível, nos obrigatórios) e aparece um aviso escrito. |
| N2 | Surge o 6º encaixe (2º sobressalente). |
| N3 | Sem minigame: resultado "bom" fixo; o texto "Automático: bom" aparece no lugar da barra. |
| Chave `minigames` desligada | Sem minigame; resultado "normal". |
| Minigame rodando | Barra com marcador por até 3 s; só o 1º toque conta; Pular sempre visível. |
| Resultado | "normal / bom / ótimo" em texto, no mesmo quadro do toque; a tela volta ao pátio. |

**Ressurreição**

| Estado | Comportamento |
|---|---|
| Sem corpo | "Reanimar" desabilitado: "falta corpo". |
| Sem runa em estoque | A lista do encaixe mostra só "nenhuma"; "Reanimar" desabilitado: "falta runa". |
| Com corpo e runa escolhida | Mostra tipo, habilidade, multiplicador de retorno e eficácia contra cada inimigo da onda (ícone + texto "eficaz / normal / fraco"). |
| Runa Instável | O retorno aparece como faixa (×0,4 a ×1,8; ×0,6 a ×1,8 com o N1). |
| N2 | O multiplicador mostrado inclui o +0,1. |
| N3 e minigame desligado | Como na Junção. |
| Reanimar ok | A criatura fica pronta, em espera, e a tela volta ao pátio. |

**Armamento**

| Estado | Comportamento |
|---|---|
| Sem criatura | "Equipar" desabilitado: "falta criatura reanimada". |
| Sem equipamento em estoque | A lista mostra "nenhum" e a mensagem "escolha um equipamento do estoque"; Voltar sai sem equipar. |
| Item selecionado | A prévia e a soma de status mostram "antes → depois" antes de equipar. |
| Todos os encaixes cheios | "Equipar" desabilitado: "a criatura já está equipada". |
| Equipar ok | O item sai do estoque e não volta. Se era o último encaixe livre, a tela fecha sozinha. |
| N2 | Surge o 2º encaixe, valendo na hora, mesmo com a criatura já equipada. |
| N3 | A linha "Próximo nível" some. |

**Alquimia**

| Estado | Comportamento |
|---|---|
| Sem receita selecionada | "Fabricar" desabilitado: "escolha uma receita". |
| Receita sem ingrediente | "Fabricar" desabilitado com o que falta: "falta 1 Bile Cinzenta". |
| Receita possível | "Fabricar" habilitado; o detalhe mostra custo e estoque de ingredientes e poções. |
| Fabricar ok | Ingredientes saem do estoque e a poção entra (2 poções no N3 pelo mesmo custo); a tela continua aberta. |

**Comum às quatro:** Esc ou Voltar sem confirmar não consome nada. Com a tela aberta, o terminal não abre e um toque em outra estação do pátio é ignorado.

**Carregamento e erro:** não há carregamento (dados locais e em memória) nem erro de sistema; toda falha do jogador é uma recusa escrita (P7). Falha de telemetria é silenciosa e nunca bloqueia a tela.

---

## Interaction Map

Convenção: "Toque / Mouse" no `pointerdown` (P2). O 2º toque "Confirmar?" (2 s) só vale em toque e só para **Equipar** e **Fabricar**; Montar e Reanimar agem no 1º toque (a escolha dos encaixes já é reversível).

**Comum às quatro**

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Voltar (40×40) | Volta ao pátio | Esc | Fecha a estação, nada consumido | n/a |
| Linha da lista | Seleciona e mostra o detalhe | W/S ou ↑/↓ | Atualiza o detalhe | Linha realçada |
| ▲ / ▼ | Página anterior ou seguinte | PgUp/PgDn | Pagina | n/a |

**Junção**

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Encaixe | Abre a lista de estoque dele | A/D ou ←/→ muda de encaixe; Enter abre | Troca prévia e status pela lista | Encaixe selecionado com contorno |
| Linha da lista | Preenche o encaixe (a peça anterior volta ao estoque) | Enter | Atualiza a prévia e a soma | A peça "trava" e a criatura se redesenha no mesmo quadro |
| Linha "nenhuma" | Esvazia o encaixe | Enter | Idem | Idem |
| Encaixe cheio (toque de novo) | Esvazia | Del ou Backspace | Idem | Idem |
| Montar | Consome as peças e inicia o minigame | Enter | Corpo montado | Som e animação de encaixe |

**Ressurreição**

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Encaixe da runa | Abre a lista de runas | Enter | Lista no lugar da prévia | Contorno |
| Linha de runa | Preenche | Enter | Mostra tipo, habilidade, eficácia | A eficácia atualiza no mesmo quadro |
| Reanimar | Consome a runa e inicia o minigame | Enter | Criatura reanimada | Resultado em texto |

**Minigame (P9)**

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Área inteira (acima da barra de ações) | 1 toque trava o marcador | Espaço ou Enter | Resultado "normal / bom / ótimo" | Texto no mesmo quadro; toques seguintes ignorados |
| Pular | Resultado "normal" | Esc | Idem | n/a |

**Armamento**

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Linha de equipamento | Seleciona; a prévia mostra antes → depois | W/S, A/D | Atualiza | Linha realçada |
| Equipar | Toque: 1º toque vira "Confirmar?" por 2 s, 2º equipa. Mouse: direto | Enter direto | O item ocupa o encaixe livre e sai do estoque | Encaixe preenchido; fecha sozinha se foi o último |

**Alquimia**

| Componente | Toque / Mouse | Teclado | Efeito | Feedback |
|---|---|---|---|---|
| Linha de receita | Seleciona; mostra custo e estoque | W/S | Atualiza o detalhe | Linha realçada |
| Fabricar | Toque: 2 toques. Mouse: direto | Enter direto | Gasta ingredientes e soma a poção | O estoque de poções sobe no mesmo quadro |

**Ordem de foco (Tab e W/S):** Voltar, encaixes (cima para baixo), lista de estoque (quando aberta), botão de ação (Montar, Reanimar, Equipar ou Fabricar). No minigame o único foco é Pular; Espaço e Enter acionam o toque.

---

## Data Requirements

| Dado | Dono | Estação faz | Onde |
|---|---|---|---|
| Verba e rodada atual | Expediente | lê | barra de estado |
| Estoque de peças, runas, equipamentos, ingredientes e poções | Estoque | lê e escreve (consome ao confirmar; a poção entra ao fabricar) | todas |
| Catálogo de peças e runas (status, passivas, tipo, habilidade, retorno) | Criatura | lê | Junção, Ressurreição |
| Regras de soma de status | Criatura | lê (a tela só exibe o resultado) | Junção, Armamento |
| Corpo ou criatura em espera | Criatura | lê e escreve (cria o corpo; a Ressurreição o promove a criatura; o Armamento grava o equipamento) | Junção, Ressurreição, Armamento |
| Onda atual e eficácia por inimigo | Inimigos | lê | Ressurreição |
| Nível da estação e liberação do dia | Estações | lê | todas |
| Equipamentos, encaixes e bônus do nível | Armamento | lê e escreve (equipa) | Armamento |
| Receitas, custo e limite de lançamentos | Alquimia | lê | Alquimia |
| Chave `minigames` e resultado do minigame | Estações | lê a chave; escreve o resultado | Junção, Ressurreição |

Regra: a tela não calcula o status final; pede o resultado ao sistema da Criatura e o exibe. Valores (tempos, bônus do minigame, custos) vêm do `config.js`.

**Atualização:** lê ao abrir e a cada mudança de encaixe ou de estoque, no mesmo quadro; nunca por polling.
**Nulo:** encaixe vazio mostra "nenhuma"; status sem torso mostra "—"; estoque 0 mostra "nenhum"; sem onda, a eficácia mostra "—".

---

## Events Fired

Telemetria da demo (snake_case, passado). Sem dado pessoal.

| Evento | Quando | Dados |
|---|---|---|
| `station_opened` | abre uma estação | estação, dia, tipo de entrada |
| `body_assembled` | Montar confirmado | peças usadas, resultado do minigame |
| `creature_resurrected` | Reanimar confirmado | runa, resultado do minigame, eficácia contra a onda |
| `equipment_equipped` | Equipar confirmado | item, encaixe |
| `potion_crafted` | Fabricar confirmado | receita, quantidade |
| `station_action_refused` | ação recusada | estação, motivo |
| `minigame_skipped` | Pular ou erro | estação |

Nenhum evento dispara efeito de jogo. A lista final é do spike e do `analytics-engineer`.

**Sem evento** (só preenche a prévia até confirmar): Voltar, selecionar linha, paginar, preencher ou esvaziar encaixe. Só Montar, Reanimar, Equipar e Fabricar geram evento.

---

## Transitions & Animations

Valores provisórios, ajustáveis no `config.js`.

| Momento | Efeito | Duração |
|---|---|---|
| Abrir a estação | A tela abre quando o goblin chega; sem animação de janela | 0 |
| Preencher ou esvaziar encaixe | A peça "trava" e a criatura se redesenha no mesmo quadro | 1 quadro |
| Trocar prévia por lista (e voltar) | Troca instantânea | 0 |
| Montar ou Reanimar | Encaixe animado e som; o minigame começa em seguida | ~300 ms |
| Minigame | O marcador percorre a barra | até 3 s |
| Resultado do minigame | Texto "normal / bom / ótimo" | ~600 ms visível |
| Equipar | O encaixe preenche; se foi o último, a tela fecha em seguida | ~300 ms |
| Fabricar | A poção entra no estoque no mesmo quadro | 1 quadro |
| Recusa | Botão treme e o motivo aparece | ~200 ms |

Com `prefers-reduced-motion`: sem tremer; o resultado do minigame e a recusa só trocam o texto. O marcador do minigame é conteúdo do jogo, mas o minigame tem Pular sempre visível e o N3 o automatiza.

---

## Input Method Completeness Checklist

| Verificação | Estado | Nota |
|---|---|---|
| Toda ação alcançável só por toque | Sim | Encaixes, linhas, ▲/▼, Montar, Reanimar, Equipar, Fabricar, Pular e Voltar têm alvo ≥ 40×40 |
| Toda ação alcançável só por mouse | Sim | Mesmos alvos; sem arrastar |
| Toda ação alcançável só por teclado | Sim | W/S, A/D, setas, Enter, Esc, Espaço (minigame), Del/Backspace (esvaziar), PgUp/PgDn |
| Nenhuma informação só em hover | Sim | Detalhe fixo e prévia (P6, P8) |
| Nenhum gesto exclusivo de toque | Sim | Só toque simples; `touch-action: none` |
| Confirmação contra toque errado | Parcial | Equipar e Fabricar pedem "Confirmar?" só em toque; Montar e Reanimar não (a escolha dos encaixes é reversível) |
| Foco visível para teclado | Sim | Contorno de 2 px |
| Gamepad | Não | Fora do escopo da demo (`Gamepad Support: None` na configuração) |
| Funciona em retrato | Não | Pausa com o aviso "gire o celular" (P4); o que o minigame faz ao retomar está em aberto |

---

## Accessibility

Sem `design/accessibility-requirements.md`; esta seção registra só o que as estações garantem.

- **Texto:** 12 px lógicos para texto de decisão (nomes, status, motivos); 8 px só para rótulos curtos (P3). Contraste mínimo 4,5:1 (cores da art bible, ainda inexistente).
- **Cor nunca é o único sinal:** eficácia (ícone + texto), encaixe selecionado (contorno), recusa (texto), resultado do minigame (texto).
- **Alvos:** 40×40 lógicos no mínimo, com 4 px entre eles.
- **Tempo:** o minigame (até 3 s) é a única interação cronometrada. É sempre opcional: Pular, a chave `minigames` desligada e o N3 o dispensam, sem perda de material nem punição. O resultado "normal" é seguro.
- **Movimento:** o tremor de recusa segue `prefers-reduced-motion`. O marcador do minigame é a mecânica e continua, mas o minigame é pulável.
- **Motivos escritos** em todo botão desabilitado (P7).
- **Não coberto:** leitor de tela e remapeamento de teclas. Limitação conhecida até o nível de acessibilidade do projeto ser decidido.

---

## Localization Considerations

- Idioma da demo: pt-BR, textos em arquivo de strings (chave → texto), nunca dentro da tela.
- Cada motivo tem chave própria: "falta torso", "falta corpo", "falta runa", "já há um corpo em espera", "falta criatura reanimada", "a criatura já está equipada", "escolha um equipamento do estoque", "escolha uma receita", "falta 1 Bile Cinzenta" (item e quantidade como parâmetros).
- Nomes de peças, runas, equipamentos e receitas vêm do catálogo (Criatura, Armamento, Alquimia), não da tela.
- Limites de caracteres: tabela do P3, já com 40% de margem para tradução; o que passar trunca com "…" e o texto inteiro aparece no detalhe. Rótulos de encaixe de 8 px seguem o limite de 11 caracteres.
- Resultados do minigame ("normal", "bom", "ótimo") e eficácia ("eficaz", "normal", "fraco") são chaves de string, sempre com texto e ícone.
- Outro idioma só troca o arquivo de strings.

---

## Acceptance Criteria

1. **GIVEN** uma estação liberada, **WHEN** o jogador toca ou clica nela, **THEN** o goblin anda até lá e a tela abre; com a tela aberta, o terminal não abre e um toque em outra estação é ignorado.
2. **GIVEN** a Junção sem torso, **WHEN** o jogador toca Montar, **THEN** nada é consumido e aparece "falta torso".
3. **GIVEN** a Junção com torso, **WHEN** o jogador preenche um encaixe, **THEN** a prévia e a soma de status mudam no mesmo quadro; escolher outra peça do mesmo encaixe substitui a anterior.
4. **GIVEN** um corpo ou criatura em espera, **WHEN** o jogador abre a Junção, **THEN** vê o corpo em espera e Montar fica desabilitado: "já há um corpo em espera".
5. **GIVEN** a peça de um encaixe que some do estoque com a tela aberta, **WHEN** isso acontece, **THEN** o encaixe volta a "nenhuma" e aparece um aviso escrito.
6. **GIVEN** Montar com a chave `minigames` ligada e a Junção no N0, **WHEN** o jogador toca Montar, **THEN** o minigame abre por até 3 s; o 1º toque define o resultado, os seguintes são ignorados, e Pular dá "normal".
7. **GIVEN** a Junção ou a Ressurreição no N3, **WHEN** o jogador confirma, **THEN** nenhum minigame aparece e o resultado é "bom".
8. **GIVEN** a Ressurreição sem corpo ou sem runa, **WHEN** o jogador toca Reanimar, **THEN** nada é consumido e aparece "falta corpo" ou "falta runa".
9. **GIVEN** uma runa escolhida na Ressurreição, **WHEN** a runa é tocada, **THEN** a tela mostra tipo, habilidade, retorno e a eficácia (ícone + texto) contra cada inimigo da onda.
10. **GIVEN** o Armamento sem criatura, **WHEN** o jogador o abre, **THEN** Equipar fica desabilitado: "falta criatura reanimada".
11. **GIVEN** um equipamento selecionado, **WHEN** a tela mostra a prévia, **THEN** exibe "antes → depois" dos status, e o item só sai do estoque ao equipar.
12. **GIVEN** um toque em Equipar, **WHEN** o evento é de toque, **THEN** o 1º toque vira "Confirmar?" por 2 s e só o 2º equipa; com mouse, o 1º clique equipa.
13. **GIVEN** o último encaixe livre preenchido, **WHEN** o item é equipado, **THEN** a tela fecha sozinha; no N2 o 2º encaixe vale na hora.
14. **GIVEN** todos os encaixes cheios, **WHEN** o jogador toca Equipar, **THEN** é recusado com "a criatura já está equipada".
15. **GIVEN** a Alquimia sem ingrediente, **WHEN** o jogador seleciona a receita, **THEN** Fabricar fica desabilitado com o que falta, por exemplo "falta 1 Bile Cinzenta".
16. **GIVEN** um toque em Fabricar, **WHEN** o evento é de toque, **THEN** o 1º toque vira "Confirmar?" por 2 s e só o 2º fabrica; no N3 a receita rende 2 poções pelo mesmo custo.
17. **GIVEN** qualquer estação aberta, **WHEN** o jogador toca Voltar ou aperta Esc sem confirmar, **THEN** nada é consumido.
18. **GIVEN** uma tela de 844×390 em paisagem, **WHEN** qualquer estação abre, **THEN** nenhum controle fica cortado e todo alvo tem pelo menos 40×40 lógicos.
19. **GIVEN** um teclado sem mouse, **WHEN** o jogador percorre as quatro estações, **THEN** consegue preencher, esvaziar, montar, reanimar, equipar, fabricar e voltar sem tocar o mouse.
20. **GIVEN** `prefers-reduced-motion`, **WHEN** uma ação é recusada, **THEN** não há tremor, só o texto do motivo.
21. **GIVEN** qualquer tela das estações, **WHEN** o jogador toca um controle, **THEN** a resposta visual aparece em até 1 quadro e a nova tela completa em até 100 ms (meta; medida no spike).
22. **GIVEN** uma tela de 844×340 (barra do navegador visível), **WHEN** qualquer estação abre, **THEN** nenhum controle fica cortado e todo alvo mede pelo menos 40 lógicos (≈ 37 CSS px; a meta de 44 CSS px vale a partir de 390 px de altura).
23. **GIVEN** um teclado, **WHEN** o jogador percorre cada tela com Tab ou W/S, **THEN** o foco segue a ordem definida no Interaction Map e nunca fica preso nem sai da tela.

**Evidência (UI, BLOCKING):** um screenshot retido em `production/qa/evidence/` por tela (Junção principal e com lista aberta, minigame, Ressurreição, Armamento, Alquimia), em paisagem, mais um de retrato com o aviso.

---

## Open Questions

| # | Pergunta | Dono | Resolver até |
|---|---|---|---|
| 1 | No N3 o minigame é automático e "bom" fixo, pior que "ótimo" (estacoes OQ 10): aceitar ou subir o N3 para "ótimo"? | Design | Antes de balancear |
| 2 | Retrato durante o minigame: reinicia ou retoma de onde parou? (também em `interaction-patterns.md`) | UX | Spike |
| 3 | O atalho Del/Backspace para esvaziar o encaixe é só conveniência do desktop: manter ou tirar? | UX | Pré-produção |
| 4 | O Armamento fecha sozinho ao preencher o último encaixe: em toque isso pode surpreender; manter ou exigir Voltar? | UX | Spike em aparelho |
| 5 | O protótipo grava o bônus do Armamento na hora de equipar, mas o GDD pede ler o nível ao ir à Arena (armamento OQ): o "antes → depois" mostra qual valor? | Design | Antes de implementar |
| 6 | Quantas linhas de lista cabem em ~340 px de altura visível (5 nas estações) | UX | Spike em aparelho |
| 7 | A Forja não tem spec de UX (fora do escopo da demo, ver brief) | Produção | Pós-demo |
| 8 | Nível de acessibilidade do projeto, em especial o minigame temporizado (`/ux-design accessibility`) | UX | Pré-produção |
| 9 | Telemetria das estações: lista final e consentimento LGPD | Analytics + brief | Spike |
