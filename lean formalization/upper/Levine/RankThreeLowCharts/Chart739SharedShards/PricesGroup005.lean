import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart739
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 39551 39557 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39551 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 39557 39563 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39557 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 39551 39563 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 39563 39569 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39563 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 39569 39575 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39569 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 39563 39575 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 39575 39581 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39575 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 39581 39587 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39581 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 39575 39587 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart739
