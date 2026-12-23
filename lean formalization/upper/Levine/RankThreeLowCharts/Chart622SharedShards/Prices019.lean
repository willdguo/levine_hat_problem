import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart622
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile19_0 : Holds RankThreeCachedPrices.test 35310 35316 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35310 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 35316 35322 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35316 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 35310 35322 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

end Levine.RankThreeLowCharts.Chart622
