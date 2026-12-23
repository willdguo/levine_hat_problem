import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1298
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 48799 48805 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 48799 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 48805 48811 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 48805 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 48799 48811 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

end Levine.RankThreeLowCharts.Chart1298
