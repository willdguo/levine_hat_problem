import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart84
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 9281 9287 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9281 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 9287 9293 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9287 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 9281 9293 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 9293 9299 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9293 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 9299 9302 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9299 3 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 9293 9302 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

end Levine.RankThreeLowCharts.Chart84
