import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart44
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 3382 3388 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3382 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 3388 3394 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3388 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 3382 3394 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 3394 3400 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3394 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 3400 3406 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3400 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 3394 3406 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 3406 3412 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3406 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 3412 3418 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3412 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 3406 3418 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart44
