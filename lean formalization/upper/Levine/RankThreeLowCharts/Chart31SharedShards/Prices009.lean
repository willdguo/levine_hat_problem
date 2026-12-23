import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart31
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 3159 3165 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3159 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 3165 3171 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3165 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 3159 3171 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart31
