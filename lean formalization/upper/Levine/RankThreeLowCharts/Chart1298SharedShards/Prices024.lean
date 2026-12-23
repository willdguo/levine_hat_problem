import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1298
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 48835 48837 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 48835 2 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 48835 48837 :=
  tile24_0

end Levine.RankThreeLowCharts.Chart1298
