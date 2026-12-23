import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1075
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds RankThreeCachedPrices.test 45569 45575 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45569 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 45575 45581 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45575 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 45569 45581 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart1075
