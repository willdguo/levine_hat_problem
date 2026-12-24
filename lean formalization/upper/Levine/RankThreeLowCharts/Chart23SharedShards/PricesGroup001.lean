import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart23
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 2318 2324 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2318 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 2324 2330 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2324 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 2318 2330 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 2330 2336 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2330 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 2336 2342 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2336 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 2330 2342 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 2342 2348 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2342 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 2348 2354 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2348 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 2342 2354 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart23
