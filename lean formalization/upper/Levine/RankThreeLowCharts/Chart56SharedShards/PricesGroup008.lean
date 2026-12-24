import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart56
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 5590 5596 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5590 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 5596 5602 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5596 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 5590 5602 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 5602 5608 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5602 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 5608 5614 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5608 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 5602 5614 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 5614 5620 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5614 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 5620 5626 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5620 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 5614 5626 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart56
