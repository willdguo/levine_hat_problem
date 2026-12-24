import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart56
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 5446 5452 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5446 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 5452 5458 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5452 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 5446 5458 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 5458 5464 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5458 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 5464 5470 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5464 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 5458 5470 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 5470 5476 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5470 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 5476 5482 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5476 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 5470 5482 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart56
