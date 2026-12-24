import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart435
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 24869 24875 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24869 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 24875 24881 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24875 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 24869 24881 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 24881 24887 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24881 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 24887 24893 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24887 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 24881 24893 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 24893 24899 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24893 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 24899 24905 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24899 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 24893 24905 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart435
