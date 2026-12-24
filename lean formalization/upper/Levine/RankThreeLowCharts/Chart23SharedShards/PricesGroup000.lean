import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart23
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 2282 2288 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2282 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 2288 2294 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2288 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 2282 2294 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 2294 2300 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2294 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 2300 2306 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2300 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 2294 2306 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 2306 2312 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2306 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 2312 2318 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2312 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 2306 2318 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart23
