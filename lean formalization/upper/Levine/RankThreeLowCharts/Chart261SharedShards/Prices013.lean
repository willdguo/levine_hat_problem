import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart261
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile13_0 : Holds RankThreeCachedPrices.test 17943 17945 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17943 2 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 17943 17945 :=
  tile13_0

end Levine.RankThreeLowCharts.Chart261
