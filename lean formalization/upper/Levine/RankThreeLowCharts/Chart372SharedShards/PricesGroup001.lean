import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart372
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 22374 22380 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22374 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 22380 22386 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22380 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 22374 22386 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 22386 22392 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22386 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 22392 22398 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22392 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 22386 22398 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 22398 22404 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22398 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 22404 22410 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22404 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 22398 22410 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart372
