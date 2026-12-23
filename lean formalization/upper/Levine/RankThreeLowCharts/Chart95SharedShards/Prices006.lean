import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart95
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 10234 10240 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10234 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 10240 10246 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10240 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 10234 10246 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart95
