import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart140
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 12308 12314 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12308 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 12314 12320 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12314 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 12308 12320 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 12320 12326 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12320 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 12326 12332 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12326 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 12320 12332 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 12332 12338 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12332 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 12338 12344 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12338 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 12332 12344 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart140
