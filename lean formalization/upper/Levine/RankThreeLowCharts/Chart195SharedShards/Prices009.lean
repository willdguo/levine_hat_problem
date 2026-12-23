import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart195
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 16230 16236 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16230 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 16236 16242 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16236 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 16230 16242 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart195
