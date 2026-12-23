import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart434
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile19_0 : Holds RankThreeCachedPrices.test 24575 24581 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24575 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 24575 24581 :=
  tile19_0

end Levine.RankThreeLowCharts.Chart434
