import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart54
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 4801 4807 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4801 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 4807 4813 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4807 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 4801 4813 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 4813 4819 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4813 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 4819 4825 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4819 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 4813 4825 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 4825 4831 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4825 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 4831 4837 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4831 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 4825 4837 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart54
