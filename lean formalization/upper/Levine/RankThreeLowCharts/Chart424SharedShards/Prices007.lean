import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart424
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds RankThreeCachedPrices.test 24036 24042 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24036 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 24042 24048 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24042 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 24036 24048 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart424
