import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart83
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile39_0 : Holds RankThreeCachedPrices.test 8955 8957 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8955 2 (by kernel_check_true)

theorem pricesRange39 : Holds RankThreeCachedPrices.test 8955 8957 :=
  tile39_0

end Levine.RankThreeLowCharts.Chart83
