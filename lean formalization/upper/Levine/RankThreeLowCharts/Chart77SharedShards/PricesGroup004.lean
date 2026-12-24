import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 7326 7332 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7326 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 7332 7338 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7332 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 7326 7338 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 7338 7344 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7338 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 7344 7350 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7344 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 7338 7350 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 7350 7356 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7350 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 7356 7362 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7356 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 7350 7362 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart77
