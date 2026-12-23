import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart260
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 17687 17693 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17687 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 17693 17699 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17693 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 17687 17699 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart260
