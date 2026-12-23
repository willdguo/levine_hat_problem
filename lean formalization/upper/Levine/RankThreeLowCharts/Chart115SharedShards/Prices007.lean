import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart115
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds RankThreeCachedPrices.test 11153 11157 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11153 4 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 11153 11157 :=
  tile7_0

end Levine.RankThreeLowCharts.Chart115
