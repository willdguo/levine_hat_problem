import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart252
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 17288 17294 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17288 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 17294 17300 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17294 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 17288 17300 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart252
