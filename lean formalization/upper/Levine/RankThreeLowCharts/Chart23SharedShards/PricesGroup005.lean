import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart23
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 2462 2468 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2462 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 2468 2474 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2468 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 2462 2474 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 2474 2480 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2474 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 2480 2486 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2480 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 2474 2486 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 2486 2492 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2486 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 2492 2498 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2492 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 2486 2498 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart23
