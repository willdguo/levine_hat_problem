import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1257
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 47804 47810 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47804 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 47810 47816 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47810 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 47804 47816 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 47816 47822 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47816 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 47822 47828 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47822 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 47816 47828 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 47828 47834 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47828 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 47834 47840 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47834 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 47828 47840 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart1257
