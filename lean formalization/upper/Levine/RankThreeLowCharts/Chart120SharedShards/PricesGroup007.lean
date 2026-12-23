import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart120
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 11452 11458 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11452 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 11458 11464 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11458 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 11452 11464 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 11464 11465 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11464 1 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 11464 11465 :=
  tile22_0

end Levine.RankThreeLowCharts.Chart120
