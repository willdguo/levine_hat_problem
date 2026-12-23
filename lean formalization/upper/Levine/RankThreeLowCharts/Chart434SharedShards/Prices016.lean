import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart434
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds RankThreeCachedPrices.test 24539 24545 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24539 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 24545 24551 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24545 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 24539 24551 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

end Levine.RankThreeLowCharts.Chart434
