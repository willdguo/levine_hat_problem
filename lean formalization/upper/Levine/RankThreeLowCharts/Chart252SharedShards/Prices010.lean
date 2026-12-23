import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart252
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds RankThreeCachedPrices.test 17264 17270 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17264 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 17270 17276 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17270 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 17264 17276 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart252
