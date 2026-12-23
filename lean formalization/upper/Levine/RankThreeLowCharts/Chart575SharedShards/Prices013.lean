import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart575
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile13_0 : Holds RankThreeCachedPrices.test 34418 34424 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34418 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 34424 34430 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34424 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 34418 34430 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

end Levine.RankThreeLowCharts.Chart575
