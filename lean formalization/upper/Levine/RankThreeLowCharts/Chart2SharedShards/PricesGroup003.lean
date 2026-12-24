import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart2
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 234 240 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 234 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 240 246 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 240 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 234 246 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 246 252 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 246 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 252 258 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 252 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 246 258 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 258 264 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 258 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 264 270 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 264 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 258 270 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart2
