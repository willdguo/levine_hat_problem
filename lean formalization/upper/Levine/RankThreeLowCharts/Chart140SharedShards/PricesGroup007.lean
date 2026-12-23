import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart140
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 12272 12278 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12272 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 12278 12284 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12278 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 12272 12284 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 12284 12290 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12284 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 12290 12296 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12290 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 12284 12296 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 12296 12302 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12296 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 12302 12308 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12302 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 12296 12308 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart140
