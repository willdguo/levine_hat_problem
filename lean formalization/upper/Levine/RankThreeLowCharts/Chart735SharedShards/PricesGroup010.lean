import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart735
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 39363 39369 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39363 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 39369 39371 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39369 2 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 39363 39371 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

end Levine.RankThreeLowCharts.Chart735
