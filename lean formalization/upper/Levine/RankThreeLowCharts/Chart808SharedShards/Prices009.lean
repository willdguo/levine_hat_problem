import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart808
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 41560 41566 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41560 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 41566 41572 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41566 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 41560 41572 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart808
