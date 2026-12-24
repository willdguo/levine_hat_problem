import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart435
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 24833 24839 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24833 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 24839 24845 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24839 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 24833 24845 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 24845 24851 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24845 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 24851 24857 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24851 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 24845 24857 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 24857 24863 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24857 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 24863 24869 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24863 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 24857 24869 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart435
