import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart424
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 24060 24066 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24060 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 24066 24072 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24066 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 24060 24072 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart424
