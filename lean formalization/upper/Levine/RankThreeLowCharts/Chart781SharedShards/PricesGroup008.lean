import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart781
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 40691 40697 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40691 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 40697 40703 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40697 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 40691 40703 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 40703 40709 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40703 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 40709 40715 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40709 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 40703 40715 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 40715 40721 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40715 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 40721 40727 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40721 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 40715 40727 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart781
