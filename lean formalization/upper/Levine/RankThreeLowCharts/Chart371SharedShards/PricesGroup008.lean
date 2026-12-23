import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart371
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 22267 22273 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22267 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 22273 22279 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22273 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 22267 22279 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 22279 22285 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22279 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 22285 22291 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22285 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 22279 22291 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 22291 22297 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22291 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 22297 22303 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22297 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 22291 22303 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart371
