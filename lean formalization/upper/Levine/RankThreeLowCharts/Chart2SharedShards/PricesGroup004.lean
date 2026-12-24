import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart2
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 270 276 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 270 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 276 282 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 276 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 270 282 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 282 288 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 282 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 288 294 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 288 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 282 294 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 294 300 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 294 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 300 306 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 300 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 294 306 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart2
