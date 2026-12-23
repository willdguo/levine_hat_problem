import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart16
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds RankThreeCachedPrices.test 2134 2136 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2134 2 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 2134 2136 :=
  tile10_0

end Levine.RankThreeLowCharts.Chart16
