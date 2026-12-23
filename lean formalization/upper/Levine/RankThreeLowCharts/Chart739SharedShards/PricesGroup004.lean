import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart739
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 39515 39521 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39515 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 39521 39527 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39521 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 39515 39527 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 39527 39533 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39527 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 39533 39539 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39533 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 39527 39539 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 39539 39545 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39539 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 39545 39551 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39545 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 39539 39551 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart739
