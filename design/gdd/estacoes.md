# Estações

> **Status**: Designed (pendente de review)
> **Author**: usuário + Claude (modo solo)
> **Last Updated**: 2026-12-03
> **Last Verified**: 2026-12-03
> **CD-GDD-ALIGN**: não executado (modo solo)
> **Implements Pillar**: sem pilares definidos (tier minimal); serve a progressão entre dias do `design/game-brief.md`

## Summary

O pátio do goblin deixa de ter uma bancada única e passa a ter estações: Junção (monta as partes em um corpo) e Ressurreição (a runa reanima o corpo) desde o Dia 1, e Armamento, Alquimia e Forja liberadas pela Empresa nos Dias 2 a 4. Cada vitória dá um ponto de melhoria para evoluir as estações em até 3 níveis pelo terminal, e o jogador reposiciona o pátio pelo app Planta. É a progressão entre dias: mais caminhos a cada dia, não só mais verba.

> **Quick reference** — Layer: `Foundation` · Priority: `MVP` · Key deps: `Criatura, Terminal, Expediente, Arena e rodadas; Inimigos (drops para a Forja)` *(Layer e Priority inferidos do brief, sem systems index)*

## Overview

O pátio do goblin deixa de ter uma bancada única e passa a ter **estações**, cada uma com uma tarefa na linha de produção. Duas existem desde o primeiro dia: a **Junção** monta as partes do corpo e a **Ressurreição** usa a runa para reanimar o corpo montado. A Empresa libera novas estações ao longo dos dias (Armamento, Alquimia, Forja e outras), cada uma abrindo uma decisão nova antes da arena. Com os pontos que ganha a cada vitória, o jogador evolui cada estação em até 3 níveis pelo app **Manutenção de Bancadas** do terminal, e reposiciona as estações pelo pátio com o app **Planta**. É a espinha da progressão entre dias: a cada dia o jogador tem mais caminhos, não só mais verba. O jogador sente que **o setor cresce e vira dele**: uma bancada nova a cada marco, melhorias que ele escolhe e um pátio montado do seu jeito.

## Detailed Design

> `game-designer`, `systems-designer`, `economy-designer` e `ux-designer` não consultados: modo solo. Revisar manualmente antes da produção.

### Core Rules

1. **Estação** é um ponto do pátio com uma tarefa. Tem estado (bloqueada ou liberada), nível (0 a 3) e posição. O jogador clica nela, o goblin anda até lá e ela abre, como hoje. As estações processam **na hora**; o custo é andar até elas.
2. **Linha de produção:** Junção → Ressurreição → Armamento (a partir do Dia 2; opcional) → Arena.
   - **Junção** (base): o jogador escolhe as partes (torso obrigatório; membros superiores, inferiores, cabeça e sobressalente opcionais) e produz um **corpo montado**, inanimado, com Vida, Força e Resistência somados e as passivas. As peças são consumidas.
   - **Ressurreição** (base): o jogador escolhe uma **runa** do estoque e ela reanima o corpo montado. A runa define o tipo, a habilidade com gatilho e o multiplicador de retorno (regras da Criatura). A runa é consumida e o resultado é a **criatura**, pronta para a arena.
   - Sem runa, o corpo não vai à arena. Há **um corpo ou criatura em espera por vez**.
3. **Equipamento** só existe depois da estação **Armamento** (liberada no Dia 2) e é equipado **só nela**, em criatura já reanimada; a Junção e a Ressurreição nunca têm encaixe de equipamento. Antes do Dia 2 o Shopping não vende Lâmina nem Placa.
4. **Liberação por dia**, numa tabela de dados: Dia 1 Junção e Ressurreição; Dia 2 Armamento; Dia 3 Alquimia; Dia 4 Forja. A Empresa avisa por e-mail na abertura do dia e uma caixa nova aparece no pátio, no ponto livre mais próximo do padrão. Dia 5 em diante não libera nada no MVP *(outras estações: Open Questions)*.
5. **Estações de desbloqueio (regras e ganchos), todas instantâneas e sem minigame:**

| Estação | Dia | Tarefa | Gancho (detalhe em GDD próprio) |
|---|---|---|---|
| Armamento | 2 | Equipar a criatura (encaixe de equipamento) | N2 libera um segundo equipamento |
| Alquimia | 3 | Criar poções com ingredientes | Poções lançadas pelo jogador **durante a luta** (curam ou dão efeitos); detalhes em `alquimia.md` |
| Forja | 4 | Criar equipamentos com matéria-prima e blueprints | Matéria-prima vem de **drops dos Inimigos** e do Shopping; os blueprints caem na vitória da 5ª rodada; detalhes em `forja.md` |

6. **Pontos de melhoria:** +1 por **vitória** numa rodada (derrota não dá). Acumulam entre os dias. Cada estação tem 3 níveis; custo 1, 2 e 3 pontos *(provisório: 6 por estação, então 5 estações custam 30, e o máximo ganhável é 25: não dá para maximizar tudo)*. Melhorar só pelo app **Manutenção de Bancadas** (o terminal não abre na luta), sem reembolso.
7. **Melhorias por nível** *(provisório)*:
   - **Junção:** N1 +10% de Vida do corpo; N2 um segundo encaixe de sobressalente; N3 automatiza o minigame (resultado "ótimo" fixo, +10%).
   - **Ressurreição:** N1 a Runa Instável sobe o mínimo de ×0,4 para ×0,6; N2 +0,1 no multiplicador de retorno da runa; N3 automatiza o minigame (resultado "ótimo" fixo, +10%).
   - **Armamento, Alquimia e Forja:** sem minigame; os níveis estão no GDD de cada uma.
     - **Armamento** (`armamento.md`): N1 +20% no efeito do equipamento; N2 segundo encaixe; N3 +1 de Resistência por equipamento (provisório).
     - **Alquimia** (`alquimia.md`): N1 +25% no efeito das poções; N2 2 lançamentos por luta; N3 2 poções por receita.
     - **Forja** (`forja.md`): N1 -1 Aço Bruto por receita; N2 2 itens por receita; N3 +20% no efeito dos itens forjados.
8. **Minigame, só na Junção e na Ressurreição:** ao usar uma delas, um *time clicker* opcional de até 3 s, em que o marcador percorre uma barra e o jogador clica na zona. **Sem falha:** o resultado é *normal*, *bom* ou *ótimo* e dá um bônus pequeno no efeito principal da estação (+0%, +5% e +10%, provisório). **Efeito principal:** na **Junção**, a Vida e a Força do corpo (`criatura.md`, regra 2, passo 2); na **Ressurreição**, o multiplicador de retorno da runa (`retorno_final = retorno_da_runa × (1 + bônus)`, mais o +0,1 do N2 somado antes). Clicar fora ou **pular** vale *normal*. Chave `minigames` no `config.js` para ligar e desligar os dois; se desligada, tudo vale *normal*. As outras estações não têm minigame.
9. **Layout do pátio** pelo app **Planta**: o mapa mostra as estações e o jogador arrasta cada uma para outra posição da grade de 24 px. Posição válida = dentro do pátio, sem sobrepor outra estação, o terminal ou a arena, e **sem bloquear o caminho**: todas as estações e o terminal continuam alcançáveis. Reposicionar é grátis e ilimitado. O terminal só abre fora da luta e sem estação aberta (`terminal.md` regra 1), então a Planta e a Manutenção de Bancadas nunca ficam em estado bloqueado. O terminal e a arena são fixos no MVP.
10. **Decoração** *(pós-MVP, ganchos)*: miscelâneas coletáveis, colocáveis pela Planta; só decorativas, **nunca** afetam a mecânica.
11. **O jogador não pode:** usar uma estação não liberada; pular a Ressurreição; melhorar sem pontos; deixar uma estação ou o terminal sem caminho.

### States and Transitions

| Estado | Vai para | Quando |
|---|---|---|
| Estação bloqueada | Liberada | Chega o dia da tabela |
| Liberada (nível n) | Em uso | O jogador clica e o goblin chega |
| Em uso | Liberada | Confirma ou Esc |
| Liberada (nível n) | Liberada (nível n+1) | Melhoria paga em Manutenção de Bancadas |
| Sem corpo | Corpo montado | Junção confirma |
| Corpo montado | Criatura | Ressurreição confirma com runa |
| Criatura | Perdida | Fim da luta (regra da Criatura) |

### Interactions with Other Systems

| Sistema | O que flui | Dono da interface |
|---|---|---|
| Criatura | Junção produz o corpo; Ressurreição aplica a runa | Estações define o fluxo; Criatura define os status, tipos e gatilhos |
| Inimigos | Drops de matéria-prima para a Forja (gancho) | Inimigos |
| Terminal | Apps Manutenção de Bancadas e Planta; o Shopping vende matéria-prima e equipamento por liberação | Terminal |
| Expediente | O dia libera estações; dia refeito restaura níveis, pontos e posições do início do dia | Expediente |
| Arena | Recebe a criatura; poções lançadas na luta (gancho) | Arena |
| Estoque / Shopping | Peças, runas e matérias-primas | Estoque |

## Edge Cases

> `systems-designer` não consultado: modo solo. Revisar manualmente antes da produção.

- **Se o jogador tentar ressuscitar sem corpo montado, ou sem runa no estoque:** a Ressurreição recusa, nada é consumido e a tela escreve o que falta ("falta corpo" ou "falta runa").
- **Se o jogador tentar montar na Junção sem torso:** recusa, sem consumo ("falta torso").
- **Se já houver um corpo ou criatura em espera e o jogador abrir a Junção:** ela mostra o corpo em espera e recusa montar outro, até ele ser reanimado e usado na arena.
- **Se o jogador sair da Junção sem confirmar (Esc):** nada é consumido e nenhum corpo se forma.
- **Se o dia fechar com um corpo montado ou criatura em espera:** é recolhido pela Empresa, sem retorno (como na Criatura).
- **Se o minigame for pulado, o clique falhar ou a chave `minigames` estiver desligada:** o resultado é *normal* (+0%); nunca há perda de material.
- **Se o jogador clicar duas vezes seguidas no minigame:** só o primeiro clique conta.
- **Se a rodada for derrota:** não dá ponto de melhoria; os pontos acumulados nunca diminuem por derrota.
- **Se o jogador tentar melhorar sem pontos suficientes:** o botão fica desabilitado com o motivo ("faltam n pontos"); nada muda.
- **Se o jogador tentar abrir o terminal durante uma luta ou com uma estação aberta:** nada acontece; o terminal não abre (`terminal.md` regra 1), então Manutenção e Planta nunca recebem melhoria ou arrasto nesse estado.
- **Se uma estação já estiver no nível 3:** não há botão de melhoria; o app mostra "nível máximo".
- **Se o dia for refeito (demissão recomendada do Dia 6):** níveis, pontos e posições voltam ao início do dia perdido.
- **Se o jogador soltar uma estação sobre outra, sobre a arena ou o terminal, ou fora do pátio:** a posição é inválida, a estação volta ao ponto anterior e o app avisa.
- **Se o novo local bloquear o caminho até alguma estação ou até o terminal:** a posição é inválida, mesma resposta.
- **Se chegar o dia de liberar uma estação e não houver ponto livre no pátio:** a caixa vai para o primeiro ponto livre na ordem da grade; se o pátio estiver cheio, a liberação fica pendente e a Planta pede espaço (não deve ocorrer no MVP, com 5 estações).
- **Se o jogador clicar numa estação ainda não liberada:** nada acontece.
- **Se o jogador pagar duas melhorias com dois cliques seguidos:** a primeira é aplicada; a segunda cobra do saldo restante ou é recusada se não houver pontos.

## Dependencies

| Sistema | Direção | Natureza | Interface |
|---|---|---|---|
| Criatura (`criatura.md`) | Esta depende dela | Hard | Status, tipos, gatilhos e regras do corpo e da criatura; o fluxo de montagem passa a ser daqui |
| Terminal (`terminal.md`) | Esta depende dele e vice-versa | Hard | Apps Manutenção de Bancadas e Planta; o Shopping vende matéria-prima e equipamento por liberação |
| Expediente *(sem GDD)* | Esta depende dele | Hard | Dia e rodada liberam estações e dão pontos de melhoria; dia refeito restaura o estado |
| Arena (`arena.md`) | Dependente | Hard | Recebe a criatura; o jogador lança poções na luta (Alquimia) |
| Armamento (`armamento.md`) | Dependente | Hard | Estação liberada no Dia 2; equipa a criatura reanimada; níveis N1 a N3 |
| Alquimia (`alquimia.md`) | Dependente | Hard | Estação liberada no Dia 3; níveis N1 a N3 |
| Forja (`forja.md`) | Dependente | Hard | Estação liberada no Dia 4; níveis N1 a N3 |
| Inimigos (`inimigos.md`) | Dependente | Soft (Forja) | Drops de matéria-prima para a Forja; sem eles a Forja só usa o Shopping |
| Estoque / Shopping *(sem GDD)* | Esta depende dele | Hard | Peças, runas e matéria-prima |

**Bidirecionalidade:** `criatura.md`, `terminal.md`, `inimigos.md`, `arena.md`, `armamento.md`, `alquimia.md` e `forja.md` listam as Estações. Expediente e Estoque devem listá-las quando tiverem GDD (tier minimal: hoje não têm).

## Visual/Audio Requirements

> `art-director` não consultado: modo solo. Revisar manualmente antes da produção. **NOT SOURCEABLE: não há art bible ainda**; revisar depois de `/art-bible`.

- Cada estação tem silhueta e cor próprias, legíveis a 640×360, e um aspecto por nível (0 a 3: mais peças, mais luz rúnica). A caixa de uma estação recém-liberada aparece embrulhada com a marca da Empresa e se abre ao ser usada pela primeira vez.
- Minigame da Junção e da Ressurreição: barra curta com marcador e zona; resposta visual "normal/bom/ótimo" no mesmo frame.
- Na Planta, as estações aparecem como plantas baixas coloridas na grade, com realce verde (válido) ou vermelho (inválido) ao arrastar.
- **Áudio:** sem som no protótipo; intenção do MVP: som de encaixe na Junção, ignição rúnica na Ressurreição e um tom por faixa de resultado.

📌 **Asset Spec** — depois da art bible aprovada, rode `/asset-spec system:estacoes`.

## Game Feel

- O minigame é curto, sem punição e pulável; a dica é sempre visível. O resultado não bloqueia nem atrasa a próxima estação.
- Arrastar na Planta é imediato; o encaixe à grade dá a sensação de "assentar" sem esforço.
- Melhorar uma estação dá uma pausa curta com luz rúnica: a recompensa pelo ponto ganho.

## UI Requirements

- **Telas das estações:** Junção (encaixes, soma de status, minigame) e Ressurreição (corpo e runa, eficácia contra a onda, minigame), com motivo escrito em todo botão desabilitado.
- **Manutenção de Bancadas** (terminal): lista das estações liberadas com nível, benefício de cada nível, custo em pontos e botão; saldo de pontos sempre visível.
- **Planta** (terminal): mapa do pátio em escala, arrastar e soltar, aviso de posição inválida (a Planta nunca fica bloqueada: o terminal só abre fora da luta e sem estação aberta).
- Texto de decisão em 12 px lógicos e rótulos curtos em 8 px (`design/ux/interaction-patterns.md`, P3); alvos de toque de pelo menos 40×40; a cor nunca é o único sinal.

**Spec de UX:** `design/ux/estacoes.md` (Junção, Ressurreição, Armamento e Alquimia) e `design/ux/terminal.md` (Manutenção de Bancadas e Planta).

## Cross-References

| Documento | O que é referenciado |
|---|---|
| `design/gdd/criatura.md` | Partes, runas, tipos e regras do corpo e da criatura |
| `design/gdd/terminal.md` | Apps Manutenção de Bancadas e Planta; Shopping |
| `design/gdd/inimigos.md` | Drops para a Forja |
| `design/game-brief.md` | Pedido de estações, progressão por dias, melhorias, layout e decoração |

## Acceptance Criteria

> `qa-lead` não consultado: modo solo. Revisar manualmente antes da produção. Sem secção Formulas (tier minimal): os valores estão nas Core Rules.

1. **GIVEN** o Dia 1, **WHEN** o pátio abre, **THEN** Junção e Ressurreição estão disponíveis e Armamento, Alquimia e Forja não aparecem.
2. **GIVEN** estoque com torso e runa, **WHEN** o jogador monta na Junção e confirma, **THEN** existe um corpo montado, as peças saem do estoque e a runa continua no estoque.
3. **GIVEN** um corpo montado e uma runa de Fogo no estoque, **WHEN** o jogador confirma na Ressurreição, **THEN** a criatura existe com tipo Fogo, a runa sai do estoque e a criatura pode ir à arena.
4. **GIVEN** um corpo montado sem runa no estoque, **WHEN** o jogador abre a Ressurreição, **THEN** confirmar está desabilitado com o motivo "falta runa" e o corpo não vai à arena.
5. **GIVEN** um corpo em espera, **WHEN** o jogador tenta montar outro na Junção, **THEN** é recusado com o motivo escrito.
6. **GIVEN** o Dia 1, **WHEN** o Shopping é aberto, **THEN** não há Lâmina nem Placa à venda; **WHEN** o Dia 2 começa, **THEN** elas aparecem e o Armamento está liberado.
7. **GIVEN** o início dos Dias 2, 3 e 4, **WHEN** o dia abre, **THEN** a Empresa envia o e-mail de liberação e a estação nova aparece no pátio (Armamento, Alquimia, Forja).
8. **GIVEN** uma rodada vencida, **WHEN** o retorno é coletado, **THEN** os pontos de melhoria sobem 1; **GIVEN** uma derrota, **THEN** ficam iguais.
9. **GIVEN** 1 ponto, **WHEN** o jogador melhora a Junção para o nível 1, **THEN** os pontos vão a 0, o nível é 1 e o corpo montado tem +10% de Vida.
10. **GIVEN** 1 ponto e a Junção no nível 1, **WHEN** o jogador tenta o nível 2 (custo 2), **THEN** o botão está desabilitado com "faltam 1 pontos".
11. **GIVEN** uma estação no nível 3, **WHEN** o app abre, **THEN** mostra "nível máximo" sem botão de melhoria.
12. **GIVEN** uma luta em curso ou uma estação aberta, **WHEN** o jogador tenta abrir o terminal, **THEN** o desktop não abre e nada muda.
13. **GIVEN** a chave `minigames` ligada e a Junção no nível 0, **WHEN** o jogador usa a Junção, **THEN** aparece o minigame de até 3 s; acertar a zona dá "ótimo" (+10%), clicar fora dá "normal" e pular dá "normal".
14. **GIVEN** a Junção no nível 3, **WHEN** o jogador a usa, **THEN** o resultado é "ótimo" (+10%) sem minigame.
15. **GIVEN** a chave `minigames` desligada, **WHEN** o jogador usa a Junção ou a Ressurreição, **THEN** não aparece minigame e o resultado é "normal".
16. **GIVEN** o Armamento, a Alquimia ou a Forja, **WHEN** o jogador as usa, **THEN** nenhuma mostra minigame.
17. **GIVEN** a Planta aberta fora de luta, **WHEN** o jogador arrasta a Junção para uma posição livre e válida, **THEN** a estação muda de lugar e o goblin chega até ela por um caminho existente.
18. **GIVEN** a Planta, **WHEN** o jogador solta uma estação sobre outra, sobre o terminal ou a arena, ou onde bloqueia o caminho, **THEN** a posição é recusada, a estação volta ao ponto anterior e o app avisa.
19. **GIVEN** a Ressurreição com a runa de retorno ×1,5 e o minigame em "ótimo" (+10%), **WHEN** o jogador confirma, **THEN** o retorno final da criatura é `1,5 × 1,10 = 1,65`; com o N2 (+0,1 antes do bônus) é `(1,5 + 0,1) × 1,10 = 1,76`.
20. **GIVEN** o Dia 6 refeito (demissão recomendada), **WHEN** o dia recomeça, **THEN** níveis, pontos e posições são os do início do dia perdido.
21. **GIVEN** o fechamento do dia com um corpo ou criatura em espera, **WHEN** o dia fecha, **THEN** a Empresa recolhe o corpo ou criatura, sem retorno.
22. **GIVEN** uma estação não liberada, **WHEN** o jogador clica no lugar dela, **THEN** nada acontece.
23. **GIVEN** a tabela de liberação, **WHEN** se lê o `config.js`, **THEN** os dias de liberação, os custos de nível (1, 2, 3), os bônus do minigame e a chave `minigames` estão lá (nada fixo no código).

## Open Questions

| # | Pergunta | Dono | Resolver até |
|---|---|---|---|
| 1 | Quais "outras estações" além das cinco (por exemplo, Disseção ou Cofre)? | Diretor do jogo | Pós-MVP |
| 2 | Valores finais: pontos por vitória, custos 1/2/3, bônus +5% e +10%, duração de 3 s do minigame | Diretor do jogo | Na implementação, com `/balance-check` |
| 3 | Reembolso ou reset das melhorias (hoje sem reembolso) | Diretor do jogo | Depois de testar a progressão |
| 4 | ~~GDDs próprios do Armamento, da Alquimia e da Forja~~ Resolvida: `armamento.md`, `alquimia.md` e `forja.md` | Diretor do jogo | Resolvida |
| 5 | ~~Como o jogador lança poções na arena~~ Resolvida em `alquimia.md` e `arena.md`: lançamento em tempo real, 1 por luta (2 no N2) | Diretor do jogo | Resolvida |
| 6 | Pontos de melhoria acumulam sem limite? Passam entre ciclos? | Diretor do jogo | Na implementação |
| 7 | O terminal e a arena podem ser reposicionados no futuro? | Diretor do jogo | Pós-MVP |
| 8 | Coleção de miscelâneas decorativas: de onde vêm e quantas | Diretor do jogo + narrativa | Pós-MVP |
| 9 | O minigame deve evoluir (outros tipos além do time clicker) ou ficar neste padrão no MVP? | Diretor do jogo | Depois do playtest |
| 10 | ~~N3 fixo em "bom" (+5%), pior que acertar "ótimo"~~ Resolvida: o N3 fixa "ótimo" (+10%). O protótipo ainda usa `up_auto_q = 1` (bom); sincronizar para 2 | Diretor do jogo | Resolvida |
