import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart197
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 16516 16517 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16516 1 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 16516 16517 :=
  tile18_0

end Levine.RankThreeLowCharts.Chart197
