import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 7434 7440 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7434 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 7440 7446 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7440 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 7434 7446 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 7446 7452 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7446 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 7452 7458 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7452 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 7446 7458 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 7458 7464 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7458 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 7464 7470 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7464 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 7458 7470 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart77
