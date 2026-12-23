import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart90
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 10034 10040 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10034 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 10040 10046 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10040 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 10034 10046 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 10046 10052 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10046 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 10052 10058 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10052 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 10046 10058 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 10058 10064 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10058 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 10064 10070 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10064 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 10058 10070 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart90
