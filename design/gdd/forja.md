# Forja

> **Status**: Designed (pendente de review)
> **Author**: usuário + Claude
> **Last Updated**: 2026-12-03
> **Last Verified**: 2026-12-03
> **Implements Pillar**: (sem pillars definidos; vem do brief: monster building com risco real antes da arena)

## Summary

A Forja cria equipamentos fortes a partir de matéria-prima (drops dos inimigos e compras no Shopping) e só constrói o que o jogador já tem em blueprint, projetos que caem dos inimigos da 5ª rodada. Liga a Arena ao monster building.

> **Quick reference** — Layer: `Feature` · Priority: `MVP` · Key deps: `Estações, Terminal (Shopping), Inimigos (drops), Criatura, Armamento, Arena` *(Layer e Priority inferidos do brief, sem systems index)*

## Overview

A Forja é a estação, liberada no Dia 4, onde o jogador cria **equipamentos que o Shopping não vende**, mais fortes que a Lâmina e a Placa, a partir de **matéria-prima**: parte vem dos caçadores abatidos na Arena (drops) e parte é comprada no Shopping. O que ela pode construir depende de **blueprints**, projetos que os inimigos derrubam na **5ª rodada** do dia: sem o blueprint, o item não aparece na Forja. Cada receita exige a mistura de matéria-prima, então a luta passa a render material e projetos além de moedas, e o jogador decide o que forjar com o que tem. É a ponte entre a Arena e o monster building: vencer abastece o próximo build. O jogador sente que **o trabalho sujo da arena vira equipamento seu**: o projeto que caiu do último caçador e a lasca que sobrou viram um item que ninguém mais pode lhe vender.

## Detailed Design

### Core Rules

1. **Liberação:** a Forja chega no Dia 4 (`unlock_forge`). Os blueprints, porém, caem desde o Dia 1 e esperam guardados.
2. **Matéria-prima** (entra no estoque):
   - **Drops (fixos por inimigo, 1 por abate):** Caçador e Arqueiro → **Couro Rachado**; Brutamontes → **Ferro Bruto**; Piromante → **Brasa**; Criomante → **Geada**; Exorcista → **Pó Sagrado**. Abates feitos antes de uma derrota também valem. O dossiê mostra o que cada inimigo solta.
   - **Compra:** **Aço Bruto** (15), no Shopping, aba "Materiais" a partir do Dia 4.
3. **Blueprints:** vencer a **5ª rodada** do dia entrega **1 blueprint**, o próximo ainda não obtido, na ordem: Lâmina Afiada, Placa Reforçada, Escudo de Ferro, Amuleto Elemental. Derrota na 5ª rodada não entrega: o blueprint continua pendente e cai na próxima vitória da 5ª rodada. Com os 4 em mãos, não cai mais nenhum.
4. **Receitas** (só aparecem na Forja com o blueprint; sem ele a linha mostra "???" e a dica "vença a 5ª rodada"):

   | Item (blueprint) | Efeito | Matéria-prima |
   |---|---|---|
   | Lâmina Afiada | +7 Força | 3 Couro Rachado + 1 Aço Bruto |
   | Placa Reforçada | +60 Vida | 3 Ferro Bruto + 1 Aço Bruto |
   | Escudo de Ferro | +4 Resistência | 2 Ferro Bruto + 2 Couro Rachado + 1 Aço Bruto |
   | Amuleto Elemental | +4 Força, +30 Vida, +2 Resistência | 1 Brasa + 1 Geada + 1 Pó Sagrado + 2 Aço Bruto |

5. **Forjar:** instantâneo, sem minigame. Gasta a matéria-prima e coloca o equipamento no estoque, onde o Armamento o equipa como qualquer outro (mesmo encaixe de equipamento, regras do Armamento).
6. **Equipamento forjado não é vendido no Shopping:** forjar é o único jeito de obtê-lo.
7. **Melhorias da estação** (Manutenção de Bancadas, custo 1/2/3, acumulativas):
   - **N1:** cada receita gasta **1 Aço Bruto a menos** (mínimo 0).
   - **N2:** cada receita rende **2 itens** pelo custo de uma.
   - **N3:** **+20%** no efeito dos itens forjados (arredondado por item). O bônus é **gravado no item na hora de forjar**: um item forjado antes do N3 continua com o valor antigo.
8. **O jogador não pode:** forjar sem blueprint ou sem matéria-prima, comprar os drops no Shopping, nem vender ou descartar itens.

**Mudanças em outros GDDs** (já aplicadas): `inimigos.md` ganha a coluna de drop e a Open Question 9 resolvida; `arena.md` registra o drop por abate e o blueprint na vitória da 5ª rodada.

### States and Transitions

| Estado | Vai para | Quando |
|---|---|---|
| Blueprint pendente | Blueprint em mãos | O jogador vence a 5ª rodada |
| Receita bloqueada | Receita liberada | O blueprint está em mãos **e** a Forja está liberada (Dia 4) |
| Receita liberada | Forjada | O jogador confirma com matéria-prima suficiente |
| Forja indisponível | Disponível | O dia chega ao Dia 4 (`unlock_forge`) |

### Interactions with Other Systems

| Sistema | Entra | Sai |
|---|---|---|
| Arena | Abates (drops) e a vitória da 5ª rodada (blueprint) | — |
| Inimigos | O tipo de cada inimigo define o drop | Dossiê com o drop |
| Terminal | O Shopping vende Aço Bruto; a Manutenção gasta pontos | Estoque |
| Estações | Liberação no Dia 4; níveis N1 a N3 | — |
| Armamento | O equipamento forjado no estoque | O item é equipado como os demais |
| Criatura | Encaixe de equipamento | — |

## Edge Cases

- **Se o jogador vence a 5ª rodada com os 4 blueprints já em mãos:** nenhum blueprint cai e o resultado não mostra a linha de blueprint.
- **Se o jogador vence a 5ª rodada no Dia 1, 2 ou 3 (Forja ainda indisponível):** o blueprint é guardado e aparece na Forja no Dia 4. O resultado da rodada avisa "Blueprint obtido: Lâmina Afiada".
- **Se o jogador perde a 5ª rodada:** nada cai e o blueprint continua pendente.
- **Se a criatura morre no meio da luta:** os abates feitos antes da morte soltam seus drops; os inimigos que sobraram não soltam nada (regra de Inimigos).
- **Se o jogador forja sem matéria-prima suficiente:** forjar fica desabilitado com o que falta ("falta 1 Aço Bruto").
- **Se o N1 reduz o Aço Bruto da receita a 0:** a receita deixa de pedir Aço, e o Shopping continua vendendo-o normalmente.
- **Se o jogador forja no N2:** 2 itens vão ao estoque pelo custo de uma receita, como unidades separadas.
- **Se o N3 aplica +20% a um item:** cada atributo é arredondado por item (Lâmina +7 → +8; Placa +60 → +72; Escudo +4 → +5; Amuleto +4/+30/+2 → +5/+36/+2).
- **Se um item forjado é equipado com o N1 do Armamento:** os bônus se aplicam em sequência: primeiro o N3 da Forja no item, depois o +20% do Armamento (Lâmina +8 → `round(8 × 1,2) = 10`).
- **Se o jogador abre a Forja antes do Dia 4:** a estação não existe; os blueprints já obtidos ficam guardados.
- **Se o jogador refaz o dia depois do balanço:** blueprints, matéria-prima, estoque e o nível da Forja voltam ao instantâneo do início do dia, e o blueprint do dia refeito não é mantido.
- **Se o dia termina com matéria-prima ou equipamento forjado sobrando:** ficam no estoque para o dia seguinte (regra do estoque em `criatura.md`, regra 11).
- **Se o equipamento forjado traz Resistência (Escudo de Ferro, Amuleto Elemental):** soma ao status pela fórmula única da Criatura; o N1 do Armamento também a multiplica (ex.: Escudo +4 vira +5; Amuleto +2 continua +2).

## Dependencies

| Sistema | Direção | Natureza | Interface |
|---|---|---|---|
| Estações (`estacoes.md`) | Depende | Hard | Liberação no Dia 4 e níveis N1 a N3 |
| Arena (`arena.md`) | Depende | Hard | Os abates soltam drops; a vitória da 5ª rodada entrega o blueprint |
| Inimigos (`inimigos.md`) | Depende | Hard | O tipo do inimigo define o drop (coluna Drop) |
| Terminal (`terminal.md`) | Depende | Hard | O Shopping vende Aço Bruto; a Manutenção gasta os pontos |
| Armamento (`armamento.md`) | Dependente | Hard | Recebe o equipamento forjado no estoque e o equipa |
| Criatura (`criatura.md`) | Dependente | Soft | O encaixe de equipamento recebe os itens forjados |
| Alquimia (`alquimia.md`) | Relacionada | Soft | Compartilha o Shopping (abas de ingredientes e materiais); sem fluxo direto |

**Bidirecionalidade:** `arena.md`, `inimigos.md`, `armamento.md`, `estacoes.md`, `terminal.md`, `criatura.md` e `alquimia.md` já listam a Forja (tier minimal: sem GDD para o Expediente).

## Visual/Audio Requirements

- **Visual:** a estação é uma forja de ferro com bigorna, fornalha acesa e prateleiras de matéria-prima. Cada material tem ícone próprio (couro marrom, ferro cinza, brasa laranja, geada ciano, pó sagrado violeta, aço prateado). O blueprint é um rolo de papel azul com selo da Empresa. Ao forjar, a fornalha pisca e o item aparece na bigorna. Na tela de resultado da Arena, cada drop aparece como um ícone pequeno subindo do inimigo abatido; o blueprint aparece como linha própria, em dourado.
- **Áudio (a definir com o diretor de áudio):** martelada ao forjar e um tom curto ao receber o blueprint. No protótipo nenhum som é obrigatório.
- 📌 **Asset Spec:** depois que a art bible for aprovada, rode `/asset-spec system:forja`.

## Game Feel

- Forjar é instantâneo, no mesmo quadro do Enter ou do clique, sem diálogo de confirmação (a matéria-prima e o resultado estão na tela).
- A receita mostra "tem / precisa" de cada material, em verde quando basta e em vermelho quando falta.
- O resultado da luta lista os drops e o blueprint na mesma tela do retorno, sem passo extra.

## UI Requirements

- **Estação:** lista dos 4 itens (receitas liberadas e "???"), custo em material com "tem / precisa", o efeito do item e o botão "Forjar".
- **Dossiê da onda:** cada inimigo mostra o drop ao lado do nome.
- **Resultado da Arena:** linha de drops e linha de blueprint.
- **Shopping:** aba "Materiais" com Aço Bruto a partir do Dia 4.
- 📌 **UX Flag — Forja:** na pré-produção, rode `/ux-design` para a tela da estação e o resultado da Arena.

## Cross-References

| Documento | Elemento referenciado | Natureza |
|---|---|---|
| `arena.md` | Abates soltam drops; a vitória da 5ª rodada entrega o blueprint | Fluxo |
| `inimigos.md` | Coluna Drop por tipo de inimigo | Dado de entrada |
| `estacoes.md` | Liberação no Dia 4; níveis N1 a N3 | Regra |
| `terminal.md` | O Shopping vende Aço Bruto; a Manutenção gasta pontos | Fluxo |
| `armamento.md` | O equipamento forjado entra no estoque e é equipado ali | Fluxo |
| `criatura.md` | Encaixe de equipamento | Dado de entrada |

## Acceptance Criteria

> Formulas não foi autoria neste tier (minimal): os valores estão nas Core Rules e os critérios os cobrem daí.

1. **GIVEN** o Dia 1, **WHEN** o jogador vence a 5ª rodada, **THEN** o resultado mostra "Blueprint obtido: Lâmina Afiada" e o blueprint fica guardado.
2. **GIVEN** a 5ª rodada perdida, **WHEN** o resultado aparece, **THEN** nenhum blueprint é entregue e o próximo continua pendente.
3. **GIVEN** uma vitória numa rodada que não é a 5ª, **WHEN** o resultado aparece, **THEN** nenhum blueprint é entregue.
4. **GIVEN** os 4 blueprints em mãos, **WHEN** o jogador vence a 5ª rodada, **THEN** nenhum blueprint novo é entregue.
5. **GIVEN** o Dia 3, **WHEN** o pátio abre, **THEN** a Forja não aparece e o Shopping não lista Aço Bruto.
6. **GIVEN** o início do Dia 4, **WHEN** o dia abre, **THEN** a Forja aparece no pátio e o Shopping lista Aço Bruto (15).
7. **GIVEN** um Caçador abatido, **WHEN** a luta termina, **THEN** o estoque ganha 1 Couro Rachado.
8. **GIVEN** a criatura morre com 1 abate feito, **WHEN** a luta termina em derrota, **THEN** o estoque ganha só o drop desse abate.
9. **GIVEN** a Forja no Dia 4 e o blueprint da Lâmina Afiada, **WHEN** o jogador abre a Forja, **THEN** a receita da Lâmina aparece liberada e as outras mostram "???".
10. **GIVEN** 3 Couro Rachado e 1 Aço Bruto, **WHEN** o jogador forja a Lâmina Afiada, **THEN** os materiais saem e entra 1 Lâmina Afiada (+7 Força) no estoque.
11. **GIVEN** só 2 Couro Rachado, **WHEN** o jogador abre a receita da Lâmina, **THEN** forjar está desabilitado com "falta 1 Couro Rachado".
12. **GIVEN** o N1, **WHEN** o jogador forja a Placa Reforçada, **THEN** gasta 3 Ferro Bruto e 0 Aço Bruto.
13. **GIVEN** o N2, **WHEN** o jogador forja uma receita, **THEN** entram 2 itens e o custo é o de uma receita.
14. **GIVEN** o N3, **WHEN** o jogador forja a Lâmina, **THEN** o item vale +8 de Força (`round(7 × 1,2)`).
15. **GIVEN** uma Lâmina Afiada forjada, **WHEN** o jogador abre o Armamento, **THEN** ela aparece na lista de equipamentos e pode ser equipada.
16. **GIVEN** o Shopping, **WHEN** o jogador procura equipamento forjado, **THEN** não há nenhum à venda.
17. **GIVEN** a Forja, **WHEN** o jogador a usa, **THEN** não aparece minigame.

## Open Questions

| # | Pergunta | Dono | Quando |
|---|---|---|---|
| 1 | O Aço Bruto a 15 mantém a Forja viável com o budget de 100? Atenção: os itens forjados são mais fortes que os do Shopping (Lâmina Afiada +7 contra Lâmina Enferrujada +3 por 20), então o custo real é o Aço (15) mais o blueprint e os drops; o equipamento do Shopping fica como opção dos Dias 2 e 3. Confirmar no playtest que isso não torna o Shopping inútil | Diretor do jogo | Depois de jogar o Dia 4 |
| 2 | O ritmo de 1 blueprint por dia segura o jogador no catálogo de 4 itens? | Diretor do jogo | Depois de jogar os Dias 4 e 5 |
| 3 | Partes do corpo forjáveis (membros, cabeça, sobressalentes raros) | Diretor do jogo | Pós-MVP |
| 4 | Equipamentos com habilidades próprias (gatilhos) | Diretor do jogo | Quando as interações na arena crescerem |
| 5 | Blueprint por inimigo-chave em vez de por vitória da 5ª rodada | Diretor do jogo | Se o playtest achar a entrega previsível demais |
| 6 | Dia 5 em diante sem blueprint novo: o que o jogador faz com a Forja? | Diretor do jogo | Quando houver conteúdo depois do Dia 5 |
