import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart0
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 108 114 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 108 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 114 120 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 114 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 108 120 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 120 126 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 120 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 120 126 :=
  tile10_0

end Levine.RankThreeLowCharts.Chart0
