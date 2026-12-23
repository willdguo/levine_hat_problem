import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart197
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 16444 16450 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16444 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 16450 16456 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16450 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 16444 16456 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 16456 16462 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16456 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 16462 16468 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16462 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 16456 16468 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 16468 16474 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16468 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 16474 16480 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16474 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 16468 16480 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart197
