import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart631
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 35882 35888 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35882 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 35888 35894 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35888 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 35882 35894 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 35894 35900 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35894 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 35900 35906 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35900 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 35894 35906 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 35906 35912 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35906 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 35912 35918 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35912 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 35906 35918 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart631
