// PROTOTYPE - NOT FOR PRODUCTION
// Question: A tensão de risco existe? Com a receita segura sempre vencendo, o dia vira rotina sem decisão?
// Date: 2026-12-03
// Every tuning value lives here, each with value, min, max and step. The game reads them live
// through tune.<name> (index.html); the tweak panel, an add-on, writes them back here.
// Base: ficha-incremento-v1.1 (valores atuais do protótipo, ponto de partida e não verdade).
const v = (value, min, max, step) => ({ value, min, max, step });
window.CONFIG = {
  seed: 1, // every gameplay random call reads rng(), seeded from this (or ?seed= in the address)
  volume: v(0.5, 0, 1, 0.05),

  // ---- Expediente ----
  budget: v(100, 50, 300, 5),            // verba fixa de todo dia (moedas)
  rounds: v(5, 1, 8, 1),                 // cota de rodadas obrigatórias por dia
  days: v(5, 2, 8, 1),                   // dias do ciclo; do dia 6 em diante vale a demissão recomendada
  goal: v(30, 0, 100, 5),                // meta de resultado do dia (moedas)
  loan: v(50, 10, 200, 10),              // valor do empréstimo (moedas)
  loanUnlimitedDays: v(1, 0, 8, 1),      // até este dia o empréstimo é ilimitado
  loanLimitedUntil: v(3, 0, 8, 1),       // até este dia, 1 pedido por dia; depois nenhum
  incompleteFrom: v(2, 1, 8, 1),         // primeiro dia em que o encerramento incompleto existe
  incompleteTo: v(5, 1, 8, 1),           // último dia em que o encerramento incompleto existe
  demissaoDelay: v(1.5, 0.5, 4, 0.1),    // segundos até a demissão recomendada fechar o dia sozinha

  // ---- Avatar (visão superior) ----
  speed: v(110, 40, 240, 5),             // px/s
  reach: v(28, 12, 60, 2),               // alcance de interação (px)

  // ---- Itens do depósito ----
  c1_cost: v(15, 1, 80, 1), c1_hp: v(70, 10, 300, 5), c1_dmg: v(8, 1, 40, 1),     // Corpo Remendado
  c2_cost: v(40, 1, 120, 1), c2_hp: v(100, 10, 300, 5), c2_dmg: v(10, 1, 40, 1),  // Corpo Reforçado
  r1_cost: v(10, 1, 80, 1), r1_ret: v(1.0, 0.5, 3, 0.1),                          // Runa Básica (retorno x)
  r2_cost: v(20, 1, 80, 1), r2_ret: v(1.5, 0.5, 3, 0.1),                          // Runa Instável (retorno x)
  r2_min: v(0.4, 0.1, 1, 0.1), r2_max: v(1.8, 1, 3, 0.1),                          // Runa Instável: faixa do dano (x)
  e1_cost: v(20, 1, 80, 1), e1_dmg: v(3, 0, 20, 1),                                // Lâmina Enferrujada (+dano)
  e2_cost: v(20, 1, 80, 1), e2_hp: v(30, 0, 100, 5),                               // Placa de Ferro (+vida)

  // ---- Arena ----
  tick: v(0.6, 0.2, 1.5, 0.05),          // segundos por turno
  killReward: v(15, 0, 60, 1),           // moedas por caçador abatido
  winBonus: v(20, 0, 100, 5),            // moedas por vitória
  varyWaves: v(1, 0, 1, 1),              // 1 = ondas variam por rodada (hipótese 2); 0 = sempre 3 caçadores comuns
  h1_hp: v(30, 5, 120, 5), h1_dmg: v(13, 1, 40, 1),   // Caçador
  h2_hp: v(20, 5, 120, 5), h2_dmg: v(18, 1, 40, 1),   // Arqueiro
  h3_hp: v(50, 5, 120, 5), h3_dmg: v(9, 1, 40, 1),    // Brutamontes

  // ---- Índice de eficiência (oculto no jogo final) ----
  ix_start: v(50, 0, 100, 1),
  ix_win: v(2, 0, 10, 1), ix_loss: v(-1, -10, 0, 1),
  ix_cover: v(2, 0, 10, 1), ix_goal: v(5, 0, 20, 1),
  ix_warn: v(-10, -30, 0, 1),
  ix_loan1: v(-2, -20, 0, 1), ix_loan: v(-4, -20, 0, 1),
  ix_incomplete: v(-18, -40, 0, 1),
  band1: v(25, 1, 99, 1), band2: v(45, 1, 99, 1), band3: v(70, 1, 99, 1), // mínimos das faixas
  bandMargin: v(3, 0, 10, 1),            // folga para a faixa subir

  // ---- Interface ----
  radioSecs: v(6, 2, 12, 1),             // segundos que a legenda do rádio fica na tela
  exibir_desenvolvimento: v(0, 0, 1, 1), // 1 mostra o índice (só para desenvolvimento)
};
