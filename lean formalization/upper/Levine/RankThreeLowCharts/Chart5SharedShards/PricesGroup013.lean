import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart5
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile39_0 : Holds RankThreeCachedPrices.test 1284 1290 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1284 6 (by kernel_check_true)

private theorem tile39_1 : Holds RankThreeCachedPrices.test 1290 1296 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1290 6 (by kernel_check_true)

theorem pricesRange39 : Holds RankThreeCachedPrices.test 1284 1296 :=
  (SpaceCensus.CensusTable.join tile39_0 tile39_1)

private theorem tile40_0 : Holds RankThreeCachedPrices.test 1296 1302 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1296 6 (by kernel_check_true)

private theorem tile40_1 : Holds RankThreeCachedPrices.test 1302 1308 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1302 6 (by kernel_check_true)

theorem pricesRange40 : Holds RankThreeCachedPrices.test 1296 1308 :=
  (SpaceCensus.CensusTable.join tile40_0 tile40_1)

private theorem tile41_0 : Holds RankThreeCachedPrices.test 1308 1314 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1308 6 (by kernel_check_true)

private theorem tile41_1 : Holds RankThreeCachedPrices.test 1314 1320 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1314 6 (by kernel_check_true)

theorem pricesRange41 : Holds RankThreeCachedPrices.test 1308 1320 :=
  (SpaceCensus.CensusTable.join tile41_0 tile41_1)

end Levine.RankThreeLowCharts.Chart5
