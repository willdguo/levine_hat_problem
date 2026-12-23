import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart735
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 39291 39297 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39291 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 39297 39303 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39297 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 39291 39303 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 39303 39309 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39303 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 39309 39315 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39309 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 39303 39315 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 39315 39321 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39315 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 39321 39327 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39321 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 39315 39327 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart735
