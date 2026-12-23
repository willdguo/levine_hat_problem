import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1298
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile22_0 : Holds RankThreeCachedPrices.test 48811 48817 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 48811 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 48817 48823 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 48817 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 48811 48823 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

end Levine.RankThreeLowCharts.Chart1298
