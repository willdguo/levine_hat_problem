import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 7506 7512 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7506 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 7512 7518 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7512 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 7506 7518 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 7518 7524 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7518 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 7524 7530 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7524 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 7518 7530 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 7530 7536 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7530 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 7536 7542 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7536 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 7530 7542 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart77
