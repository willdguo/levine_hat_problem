import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart284
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 18958 18964 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18958 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 18964 18970 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18964 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 18958 18970 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart284
