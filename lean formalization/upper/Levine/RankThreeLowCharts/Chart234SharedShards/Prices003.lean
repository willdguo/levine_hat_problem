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

private theorem tile3_0 : Holds RankThreeCachedPrices.test 16747 16753 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16747 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 16753 16759 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16753 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 16747 16759 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart234
