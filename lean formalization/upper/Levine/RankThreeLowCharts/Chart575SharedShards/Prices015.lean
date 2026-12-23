import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart575
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 34442 34448 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34442 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 34448 34454 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34448 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 34442 34454 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart575
