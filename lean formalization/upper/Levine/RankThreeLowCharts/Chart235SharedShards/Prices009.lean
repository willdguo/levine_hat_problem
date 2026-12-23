import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart235
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 16900 16903 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16900 3 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 16900 16903 :=
  tile9_0

end Levine.RankThreeLowCharts.Chart235
