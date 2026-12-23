import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart120
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 11344 11350 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11344 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 11350 11356 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11350 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 11344 11356 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 11356 11362 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11356 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 11362 11368 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11362 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 11356 11368 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 11368 11374 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11368 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 11374 11380 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11374 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 11368 11380 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart120
