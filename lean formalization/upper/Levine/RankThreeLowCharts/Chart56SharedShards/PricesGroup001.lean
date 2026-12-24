import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart56
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 5338 5344 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5338 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 5344 5350 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5344 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 5338 5350 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 5350 5356 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5350 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 5356 5362 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5356 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 5350 5362 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 5362 5368 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5362 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 5368 5374 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5368 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 5362 5374 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart56
