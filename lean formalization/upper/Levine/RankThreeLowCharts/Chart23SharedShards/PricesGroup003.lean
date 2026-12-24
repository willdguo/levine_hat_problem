import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart23
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 2390 2396 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2390 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 2396 2402 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2396 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 2390 2402 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 2402 2408 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2402 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 2408 2414 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2408 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 2402 2414 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 2414 2420 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2414 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 2420 2426 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2420 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 2414 2426 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart23
