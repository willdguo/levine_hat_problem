import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart4
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 702 708 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 702 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 708 714 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 708 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 702 714 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 714 720 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 714 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 720 726 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 720 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 714 726 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 726 732 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 726 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 732 738 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 732 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 726 738 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart4
