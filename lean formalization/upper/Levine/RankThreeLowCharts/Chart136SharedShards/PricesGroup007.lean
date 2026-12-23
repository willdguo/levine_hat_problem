import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart136
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 11783 11789 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11783 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 11789 11795 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11789 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 11783 11795 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 11795 11801 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11795 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 11801 11807 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11801 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 11795 11807 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 11807 11813 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11807 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 11813 11819 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11813 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 11807 11819 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart136
