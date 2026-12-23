import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart479
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds RankThreeCachedPrices.test 29371 29377 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 29371 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 29377 29383 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 29377 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 29371 29383 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart479
