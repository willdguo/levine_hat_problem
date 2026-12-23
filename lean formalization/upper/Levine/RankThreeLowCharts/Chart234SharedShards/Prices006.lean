import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 16783 16789 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16783 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 16789 16792 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16789 3 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 16783 16792 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart234
