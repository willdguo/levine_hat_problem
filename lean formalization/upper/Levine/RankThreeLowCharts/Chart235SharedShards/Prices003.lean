import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart235
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 16828 16834 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16828 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 16834 16840 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16834 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 16828 16840 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart235
