import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart478
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 29220 29226 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 29220 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 29226 29232 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 29226 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 29220 29232 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart478
