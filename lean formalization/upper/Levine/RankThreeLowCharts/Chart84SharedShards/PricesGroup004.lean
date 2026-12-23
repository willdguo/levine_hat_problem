import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart84
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 9101 9107 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9101 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 9107 9113 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9107 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 9101 9113 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 9113 9119 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9113 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 9119 9125 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9119 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 9113 9125 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 9125 9131 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9125 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 9131 9137 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9131 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 9125 9137 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart84
