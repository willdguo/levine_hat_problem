import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart4
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 558 564 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 558 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 564 570 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 564 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 558 570 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 570 576 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 570 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 576 582 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 576 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 570 582 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 582 588 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 582 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 588 594 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 588 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 582 594 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart4
