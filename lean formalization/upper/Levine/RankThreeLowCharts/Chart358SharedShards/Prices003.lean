import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart358
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 21163 21169 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21163 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 21163 21169 :=
  tile3_0

end Levine.RankThreeLowCharts.Chart358
