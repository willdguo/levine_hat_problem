import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart371
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 22303 22309 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22303 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 22309 22315 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22309 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 22303 22315 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 22315 22321 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22315 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 22321 22327 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22321 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 22315 22327 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 22327 22333 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22327 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 22333 22338 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22333 5 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 22327 22338 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart371
