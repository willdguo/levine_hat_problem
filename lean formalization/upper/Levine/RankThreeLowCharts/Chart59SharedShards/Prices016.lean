import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart59
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds RankThreeCachedPrices.test 6376 6382 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6376 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 6382 6388 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6382 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 6376 6388 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

end Levine.RankThreeLowCharts.Chart59
