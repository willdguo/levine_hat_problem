import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart770
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds RankThreeCachedPrices.test 40298 40304 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40298 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 40304 40310 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40304 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 40298 40310 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

end Levine.RankThreeLowCharts.Chart770
