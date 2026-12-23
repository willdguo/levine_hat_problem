import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart770
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 40322 40328 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40322 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 40328 40334 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40328 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 40322 40334 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

end Levine.RankThreeLowCharts.Chart770
