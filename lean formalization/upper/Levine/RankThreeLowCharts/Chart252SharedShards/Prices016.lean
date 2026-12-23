import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart252
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds RankThreeCachedPrices.test 17336 17342 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17336 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 17336 17342 :=
  tile16_0

end Levine.RankThreeLowCharts.Chart252
