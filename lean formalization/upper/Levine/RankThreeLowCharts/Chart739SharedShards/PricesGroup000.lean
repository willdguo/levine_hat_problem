import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart739
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 39371 39377 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39371 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 39377 39383 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39377 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 39371 39383 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 39383 39389 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39383 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 39389 39395 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39389 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 39383 39395 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 39395 39401 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39395 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 39401 39407 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39401 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 39395 39407 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart739
