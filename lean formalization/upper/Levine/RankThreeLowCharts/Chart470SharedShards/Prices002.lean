import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart470
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds RankThreeCachedPrices.test 28537 28543 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28537 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 28543 28549 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28543 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 28537 28549 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart470
