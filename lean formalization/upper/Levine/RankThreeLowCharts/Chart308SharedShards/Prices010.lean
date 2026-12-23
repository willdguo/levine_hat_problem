import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart308
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds RankThreeCachedPrices.test 20133 20139 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20133 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 20139 20145 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20139 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 20133 20145 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart308
