import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1298
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 48727 48733 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 48727 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 48733 48739 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 48733 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 48727 48739 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart1298
