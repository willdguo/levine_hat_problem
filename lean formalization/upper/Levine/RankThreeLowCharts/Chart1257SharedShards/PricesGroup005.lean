import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1257
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 47696 47702 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47696 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 47702 47708 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47702 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 47696 47708 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 47708 47714 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47708 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 47714 47720 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47714 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 47708 47720 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 47720 47726 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47720 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 47726 47732 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47726 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 47720 47732 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart1257
