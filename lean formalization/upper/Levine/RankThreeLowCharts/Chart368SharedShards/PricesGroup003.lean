import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart368
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 21364 21370 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21364 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 21370 21376 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21370 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 21364 21376 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 21376 21382 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21376 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 21382 21388 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21382 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 21376 21388 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 21388 21394 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21388 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 21394 21400 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21394 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 21388 21400 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart368
