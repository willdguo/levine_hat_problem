import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart368
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 21256 21262 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21256 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 21262 21268 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21262 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 21256 21268 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 21268 21274 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21268 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 21274 21280 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21274 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 21268 21280 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 21280 21286 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21280 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 21286 21292 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21286 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 21280 21292 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart368
