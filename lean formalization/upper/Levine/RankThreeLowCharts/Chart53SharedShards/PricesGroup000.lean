import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart53
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 4298 4304 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4298 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 4304 4310 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4304 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 4298 4310 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 4310 4316 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4310 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 4316 4322 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4316 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 4310 4322 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 4322 4328 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4322 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 4328 4334 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4328 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 4322 4334 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart53
