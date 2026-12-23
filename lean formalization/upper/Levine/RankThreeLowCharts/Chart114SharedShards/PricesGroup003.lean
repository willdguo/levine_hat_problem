import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart114
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 11045 11051 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11045 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 11051 11057 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11051 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 11045 11057 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 11057 11063 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11057 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 11063 11069 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11063 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 11057 11069 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart114
