import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart562
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 33393 33399 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33393 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 33399 33405 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33399 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 33393 33405 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart562
