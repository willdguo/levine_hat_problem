import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart84
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 9245 9251 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9245 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 9251 9257 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9251 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 9245 9257 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 9257 9263 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9257 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 9263 9269 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9263 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 9257 9269 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 9269 9275 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9269 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 9275 9281 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9275 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 9269 9281 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart84
