import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart368
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 21544 21550 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21544 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 21550 21556 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21550 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 21544 21556 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 21556 21562 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21556 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 21562 21568 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21562 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 21556 21568 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 21568 21574 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21568 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 21574 21580 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21574 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 21568 21580 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart368
