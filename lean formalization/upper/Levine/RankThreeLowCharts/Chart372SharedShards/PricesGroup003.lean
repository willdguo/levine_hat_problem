import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart372
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 22446 22452 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22446 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 22452 22458 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22452 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 22446 22458 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 22458 22464 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22458 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 22464 22470 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22464 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 22458 22470 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 22470 22476 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22470 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 22476 22482 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22476 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 22470 22482 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart372
