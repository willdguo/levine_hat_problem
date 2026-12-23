import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1075
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 45581 45587 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45581 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 45587 45593 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45587 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 45581 45593 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart1075
