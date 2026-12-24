import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart55
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 5290 5296 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5290 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 5296 5302 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5296 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 5290 5302 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

end Levine.RankThreeLowCharts.Chart55
