import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart20
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 2280 2282 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2280 2 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 2280 2282 :=
  tile12_0

end Levine.RankThreeLowCharts.Chart20
