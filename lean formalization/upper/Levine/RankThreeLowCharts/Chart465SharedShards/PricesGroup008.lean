import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart465
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 28029 28035 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28029 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 28035 28041 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28035 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 28029 28041 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 28041 28047 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28041 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 28047 28053 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28047 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 28041 28053 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 28053 28059 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28053 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 28059 28065 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28059 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 28053 28065 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart465
