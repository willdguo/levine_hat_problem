import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 14314 14320 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14314 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 14320 14326 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14320 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 14314 14326 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 14326 14332 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14326 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 14332 14338 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14332 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 14326 14338 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 14338 14344 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14338 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 14344 14350 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14344 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 14338 14350 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart182
