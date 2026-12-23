import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart735
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 39219 39225 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39219 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 39225 39231 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39225 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 39219 39231 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 39231 39237 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39231 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 39237 39243 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39237 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 39231 39243 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 39243 39249 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39243 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 39249 39255 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39249 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 39243 39255 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart735
