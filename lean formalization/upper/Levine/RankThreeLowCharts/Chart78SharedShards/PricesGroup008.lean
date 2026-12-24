import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 8046 8052 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8046 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 8052 8058 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8052 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 8046 8058 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 8058 8064 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8058 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 8064 8070 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8064 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 8058 8070 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 8070 8076 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8070 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 8076 8082 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8076 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 8070 8082 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart78
