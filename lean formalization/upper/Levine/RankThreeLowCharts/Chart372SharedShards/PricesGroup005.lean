import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart372
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 22518 22524 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22518 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 22524 22530 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22524 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 22518 22530 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 22530 22536 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22530 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 22536 22542 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22536 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 22530 22542 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 22542 22548 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22542 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 22548 22554 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22548 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 22542 22554 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart372
