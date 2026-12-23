import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart520
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 31533 31539 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31533 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 31539 31545 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31539 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 31533 31545 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 31545 31551 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31545 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 31551 31557 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31551 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 31545 31557 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 31557 31563 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31557 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 31563 31569 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31563 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 31557 31569 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart520
