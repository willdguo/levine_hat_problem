import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart197
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 16480 16486 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16480 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 16486 16492 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16486 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 16480 16492 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 16492 16498 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16492 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 16498 16504 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16498 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 16492 16504 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 16504 16510 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16504 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 16510 16516 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16510 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 16504 16516 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart197
