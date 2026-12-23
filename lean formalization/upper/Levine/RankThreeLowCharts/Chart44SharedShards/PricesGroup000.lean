import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart44
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 3274 3280 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3274 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 3280 3286 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3280 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 3274 3286 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 3286 3292 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3286 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 3292 3298 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3292 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 3286 3298 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 3298 3304 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3298 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 3304 3310 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3304 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 3298 3310 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart44
