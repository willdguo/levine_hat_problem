import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart520
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 31245 31251 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31245 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 31251 31257 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31251 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 31245 31257 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 31257 31263 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31257 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 31263 31269 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31263 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 31257 31269 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 31269 31275 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31269 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 31275 31281 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31275 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 31269 31281 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart520
