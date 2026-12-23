import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart371
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 22231 22237 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22231 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 22237 22243 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22237 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 22231 22243 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 22243 22249 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22243 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 22249 22255 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22249 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 22243 22255 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 22255 22261 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22255 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 22261 22267 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22261 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 22255 22267 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart371
