import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart781
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 40655 40661 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40655 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 40661 40667 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40661 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 40655 40667 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 40667 40673 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40667 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 40673 40679 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40673 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 40667 40679 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 40679 40685 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40679 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 40685 40691 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40685 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 40679 40691 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart781
