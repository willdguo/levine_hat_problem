import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart45
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 3788 3794 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3788 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 3794 3800 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3794 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 3788 3800 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart45
