import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart56
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 5302 5308 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5302 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 5308 5314 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5308 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 5302 5314 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 5314 5320 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5314 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 5320 5326 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5320 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 5314 5326 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 5326 5332 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5326 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 5332 5338 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5332 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 5326 5338 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart56
