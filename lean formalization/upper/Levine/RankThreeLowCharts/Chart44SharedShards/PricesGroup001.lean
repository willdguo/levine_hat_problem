import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart44
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 3310 3316 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3310 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 3316 3322 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3316 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 3310 3322 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 3322 3328 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3322 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 3328 3334 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3328 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 3322 3334 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 3334 3340 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3334 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 3340 3346 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3340 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 3334 3346 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart44
