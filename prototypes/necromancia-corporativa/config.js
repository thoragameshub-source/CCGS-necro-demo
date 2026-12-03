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

  // ---- Itens do depósito (cada peça: custo, vida, força, resistência; ver design/gdd/criatura.md) ----
  c1_cost: v(15, 1, 80, 1), c1_hp: v(70, 10, 300, 5), c1_dmg: v(8, 1, 40, 1), c1_res: v(0, 0, 10, 1),     // Torso: Corpo Remendado
  c2_cost: v(40, 1, 120, 1), c2_hp: v(100, 10, 300, 5), c2_dmg: v(10, 1, 40, 1), c2_res: v(1, 0, 10, 1),  // Torso: Corpo Reforçado
  m1_cost: v(12, 1, 80, 1), m1_hp: v(0, 0, 100, 5), m1_dmg: v(3, 0, 20, 1), m1_res: v(0, 0, 10, 1),      // Membros sup.: Garras de Harpia
  m2_cost: v(18, 1, 80, 1), m2_hp: v(10, 0, 100, 5), m2_dmg: v(1, 0, 20, 1), m2_res: v(1, 0, 10, 1),     // Membros sup.: Braços de Golem
  p1_cost: v(10, 1, 80, 1), p1_hp: v(5, 0, 100, 5), p1_dmg: v(2, 0, 20, 1), p1_res: v(0, 0, 10, 1),      // Membros inf.: Patas de Lobo
  p2_cost: v(15, 1, 80, 1), p2_hp: v(20, 0, 100, 5), p2_dmg: v(0, 0, 20, 1), p2_res: v(1, 0, 10, 1),     // Membros inf.: Pernas de Golem
  k1_cost: v(12, 1, 80, 1), k1_hp: v(0, 0, 100, 5), k1_dmg: v(3, 0, 20, 1), k1_res: v(0, 0, 10, 1),      // Cabeça: Crânio de Cérbero
  k2_cost: v(12, 1, 80, 1), k2_hp: v(10, 0, 100, 5), k2_dmg: v(0, 0, 20, 1), k2_res: v(1, 0, 10, 1),     // Cabeça: Elmo de Osso
  s1_cost: v(15, 1, 80, 1), s1_hp: v(0, 0, 100, 5), s1_dmg: v(2, 0, 20, 1), s1_res: v(0, 0, 10, 1), s1_pas: v(2, 0, 10, 1), // Sobressalente: Asas de Morcego (passiva: resistência contra Fogo)
  s2_cost: v(15, 1, 80, 1), s2_hp: v(10, 0, 100, 5), s2_dmg: v(0, 0, 20, 1), s2_res: v(0, 0, 10, 1), s2_pas: v(2, 0, 10, 1), // Sobressalente: Escamas de Basilisco (passiva: resistência contra Gelo)
  r1_cost: v(10, 1, 80, 1), r1_ret: v(1.0, 0.5, 3, 0.1),                          // Runa Básica (Físico; retorno x)
  r2_cost: v(20, 1, 80, 1), r2_ret: v(1.5, 0.5, 3, 0.1),                          // Runa Instável (Físico; retorno x)
  r2_min: v(0.4, 0.1, 1, 0.1), r2_max: v(1.8, 1, 3, 0.1),                          // Runa Instável: faixa do dano (x)
  r3_cost: v(20, 1, 80, 1), r3_ret: v(1.0, 0.5, 3, 0.1), r3_start: v(8, 0, 40, 1), // Runa de Fogo: no início da luta, queima o 1º inimigo (dano fixo)
  r4_cost: v(20, 1, 80, 1), r4_ret: v(1.0, 0.5, 3, 0.1), r4_every: v(3, 2, 8, 1),  // Runa de Gelo: a cada N turnos o inimigo não contra-ataca
  r5_cost: v(20, 1, 80, 1), r5_ret: v(1.0, 0.5, 3, 0.1), r5_heal: v(25, 0, 100, 5), r5_low: v(0.3, 0.1, 0.9, 0.05), // Runa de Sombra: abaixo desta fração da vida, cura uma vez
  e1_cost: v(20, 1, 80, 1), e1_dmg: v(3, 0, 20, 1),                                // Lâmina Enferrujada (+dano)
  e2_cost: v(20, 1, 80, 1), e2_hp: v(30, 0, 100, 5),                               // Placa de Ferro (+vida)

  // ---- Estações (design/gdd/estacoes.md) ----
  unlock_arm: v(2, 1, 5, 1),             // dia em que a Empresa libera o Armamento (equipamento só existe a partir daqui)
  minigames: v(1, 0, 1, 1),              // 1 = Junção e Ressurreição têm o minigame opcional; 0 = tudo "normal"
  mg_dur: v(3, 1, 6, 0.5),               // segundos até o minigame acabar sozinho (resultado normal)
  mg_speed: v(0.9, 0.3, 3, 0.1),         // idas e voltas do marcador por segundo
  mg_good: v(0.16, 0.05, 0.4, 0.01),     // meia largura da zona "bom" (fração da barra)
  mg_great: v(0.05, 0.01, 0.2, 0.01),    // meia largura da zona "ótimo"
  mg_bonus_good: v(0.05, 0, 0.5, 0.01), mg_bonus_great: v(0.10, 0, 0.5, 0.01), // bônus no efeito principal da estação

  // ---- Melhorias de estação (design/gdd/estacoes.md): pontos por vitória, custo por nível e efeitos ----
  pts_win: v(1, 0, 5, 1),                // pontos de melhoria por vitória
  up_c1: v(1, 0, 10, 1), up_c2: v(2, 0, 10, 1), up_c3: v(3, 0, 10, 1), // custo do nível 1, 2 e 3 (em pontos)
  up_junc_hp: v(0.10, 0, 1, 0.05),       // Junção N1: bônus de Vida do corpo
  up_resur_min: v(0.6, 0.1, 1, 0.1),     // Ressurreição N1: novo mínimo da Runa Instável
  up_resur_ret: v(0.1, 0, 1, 0.1),       // Ressurreição N2: bônus no multiplicador de retorno da runa
  up_arm_eff: v(0.2, 0, 1, 0.05),        // Armamento N1: bônus de efeito do equipamento
  up_arm_res: v(1, 0, 5, 1),             // Armamento N3 (provisório): resistência
  up_auto_q: v(1, 0, 2, 1),              // N3 de Junção e Ressurreição: resultado fixo do minigame (0 normal, 1 bom, 2 ótimo)

  // ---- Arena ----
  tick: v(0.6, 0.2, 1.5, 0.05),          // segundos por turno
  killReward: v(15, 0, 60, 1),           // moedas por caçador abatido
  winBonus: v(20, 0, 100, 5),            // moedas por vitória
  varyWaves: v(1, 0, 1, 1),              // 1 = ondas pela tabela WAVES (design/gdd/inimigos.md); 0 = sempre 3 caçadores comuns
  effWeak: v(1.5, 1, 3, 0.1), effResist: v(0.5, 0.1, 1, 0.1), // eficácia do tipo da criatura: fraco / resistente (normal = 1,0)
  h1_hp: v(30, 5, 120, 5), h1_dmg: v(13, 1, 40, 1), h1_res: v(0, 0, 10, 1),   // Caçador
  h2_hp: v(20, 5, 120, 5), h2_dmg: v(18, 1, 40, 1), h2_res: v(0, 0, 10, 1),   // Arqueiro
  h3_hp: v(50, 5, 120, 5), h3_dmg: v(9, 1, 40, 1), h3_res: v(2, 0, 10, 1),    // Brutamontes
  h4_hp: v(24, 5, 120, 5), h4_dmg: v(12, 1, 40, 1), h4_res: v(0, 0, 10, 1),   // Piromante
  h5_hp: v(26, 5, 120, 5), h5_dmg: v(11, 1, 40, 1), h5_res: v(1, 0, 10, 1),   // Criomante
  h6_hp: v(28, 5, 120, 5), h6_dmg: v(14, 1, 40, 1), h6_res: v(1, 0, 10, 1),   // Exorcista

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

// Tabela de ondas por dia e rodada: 3 inimigos cada (1 Caçador, 2 Arqueiro, 3 Brutamontes, 4 Piromante, 5 Criomante, 6 Exorcista).
// Dia 1 só com os Físicos; os elementais entram a partir do Dia 2; do Dia 5 em diante vale a última linha.
window.WAVES = [
  [[1, 1, 1], [1, 2, 1], [2, 1, 2], [1, 3, 1], [2, 3, 1]],
  [[1, 4, 1], [5, 1, 2], [3, 4, 5], [6, 2, 1], [4, 5, 6]],
  [[2, 6, 3], [4, 4, 5], [3, 6, 4], [5, 5, 6], [6, 6, 3]],
  [[4, 5, 6], [6, 3, 2], [4, 4, 3], [5, 6, 6], [3, 4, 5]],
  [[6, 4, 3], [5, 5, 3], [4, 6, 3], [3, 3, 6], [6, 5, 4]],
];
