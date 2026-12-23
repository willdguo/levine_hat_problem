import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart59
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 6472 6474 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6472 2 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 6472 6474 :=
  tile24_0

end Levine.RankThreeLowCharts.Chart59
