import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart136
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 11891 11897 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11891 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 11891 11897 :=
  tile30_0

end Levine.RankThreeLowCharts.Chart136
