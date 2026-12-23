import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart309
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 20344 20350 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20344 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 20350 20356 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20350 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 20344 20356 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart309
