import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart267
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 18613 18619 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18613 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 18619 18625 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18619 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 18613 18625 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart267
