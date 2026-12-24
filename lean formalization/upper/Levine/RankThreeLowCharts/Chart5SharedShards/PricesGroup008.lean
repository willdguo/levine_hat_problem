import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart5
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 1104 1110 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1104 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 1110 1116 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1110 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 1104 1116 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 1116 1122 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1116 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 1122 1128 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1122 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 1116 1128 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 1128 1134 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1128 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 1134 1140 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1134 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 1128 1140 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart5
