import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart735
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 39327 39333 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39327 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 39333 39339 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39333 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 39327 39339 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 39339 39345 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39339 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 39345 39351 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39345 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 39339 39351 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 39351 39357 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39351 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 39357 39363 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39357 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 39351 39363 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart735
