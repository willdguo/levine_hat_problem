import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart625
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 35458 35464 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35458 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 35464 35470 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35464 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 35458 35470 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart625
