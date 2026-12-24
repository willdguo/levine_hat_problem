import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 14422 14428 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14422 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 14428 14434 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14428 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 14422 14434 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 14434 14440 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14434 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 14440 14446 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14440 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 14434 14446 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 14446 14452 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14446 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 14452 14458 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14452 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 14446 14458 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart182
