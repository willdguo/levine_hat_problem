import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart372
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 22338 22344 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22338 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 22344 22350 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22344 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 22338 22350 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 22350 22356 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22350 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 22356 22362 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22356 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 22350 22362 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 22362 22368 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22362 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 22368 22374 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22368 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 22362 22374 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart372
