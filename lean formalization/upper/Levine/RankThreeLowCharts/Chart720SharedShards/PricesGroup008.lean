import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart720
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 38596 38602 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38596 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 38602 38608 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38602 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 38596 38608 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 38608 38614 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38608 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 38614 38620 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38614 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 38608 38620 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 38620 38626 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38620 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 38626 38632 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38626 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 38620 38632 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart720
