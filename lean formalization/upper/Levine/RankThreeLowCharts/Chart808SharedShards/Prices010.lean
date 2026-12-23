import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart808
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds RankThreeCachedPrices.test 41572 41573 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41572 1 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 41572 41573 :=
  tile10_0

end Levine.RankThreeLowCharts.Chart808
