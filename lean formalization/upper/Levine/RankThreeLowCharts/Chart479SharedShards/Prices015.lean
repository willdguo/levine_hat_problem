import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart479
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 29419 29423 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 29419 4 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 29419 29423 :=
  tile15_0

end Levine.RankThreeLowCharts.Chart479
