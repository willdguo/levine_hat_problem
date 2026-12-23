import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart115
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds RankThreeCachedPrices.test 11129 11135 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11129 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 11135 11141 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11135 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 11129 11141 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart115
