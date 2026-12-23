import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1036
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 45281 45287 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45281 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 45287 45293 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45287 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 45281 45293 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart1036
