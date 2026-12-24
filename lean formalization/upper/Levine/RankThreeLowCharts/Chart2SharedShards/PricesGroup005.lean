import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart2
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 306 312 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 306 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 312 318 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 312 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 306 318 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 318 324 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 318 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 324 330 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 324 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 318 330 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 330 336 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 330 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 336 342 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 336 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 330 342 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart2
