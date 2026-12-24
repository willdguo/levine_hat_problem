import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart4
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile33_0 : Holds RankThreeCachedPrices.test 810 816 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 810 6 (by kernel_check_true)

theorem pricesRange33 : Holds RankThreeCachedPrices.test 810 816 :=
  tile33_0

end Levine.RankThreeLowCharts.Chart4
