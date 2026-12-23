import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart260
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds RankThreeCachedPrices.test 17639 17645 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17639 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 17645 17651 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17645 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 17639 17651 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart260
