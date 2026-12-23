import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1033
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds RankThreeCachedPrices.test 45220 45226 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45220 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 45226 45232 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45226 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 45220 45232 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart1033
