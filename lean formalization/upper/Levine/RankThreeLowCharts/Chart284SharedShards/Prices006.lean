import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart284
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 18922 18928 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18922 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 18928 18934 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18928 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 18922 18934 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart284
