import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart51
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 4032 4038 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4032 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 4038 4044 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4038 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 4032 4044 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 4044 4050 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4044 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 4050 4056 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4050 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 4044 4056 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 4056 4062 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4056 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 4062 4068 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4062 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 4056 4068 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart51
