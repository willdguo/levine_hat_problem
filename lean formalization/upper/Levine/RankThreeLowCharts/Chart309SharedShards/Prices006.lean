import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart309
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 20308 20314 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20308 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 20314 20320 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20314 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 20308 20320 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart309
