import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart305
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile19_0 : Holds RankThreeCachedPrices.test 19777 19783 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19777 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 19783 19789 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19783 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 19777 19789 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

end Levine.RankThreeLowCharts.Chart305
