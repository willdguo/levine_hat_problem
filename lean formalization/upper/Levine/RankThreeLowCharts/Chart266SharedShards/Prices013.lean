import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart266
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile13_0 : Holds RankThreeCachedPrices.test 18471 18477 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18471 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 18477 18483 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18477 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 18471 18483 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

end Levine.RankThreeLowCharts.Chart266
