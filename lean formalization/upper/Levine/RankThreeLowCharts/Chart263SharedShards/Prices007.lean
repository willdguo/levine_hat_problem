import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart263
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds RankThreeCachedPrices.test 18146 18150 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18146 4 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 18146 18150 :=
  tile7_0

end Levine.RankThreeLowCharts.Chart263
