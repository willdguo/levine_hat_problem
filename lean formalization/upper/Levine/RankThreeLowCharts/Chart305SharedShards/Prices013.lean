import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart305
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile13_0 : Holds RankThreeCachedPrices.test 19705 19711 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19705 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 19711 19717 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19711 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 19705 19717 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

end Levine.RankThreeLowCharts.Chart305
