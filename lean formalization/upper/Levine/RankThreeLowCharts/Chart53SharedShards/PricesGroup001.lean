import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart53
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 4334 4340 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4334 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 4340 4346 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4340 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 4334 4346 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 4346 4352 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4346 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 4352 4358 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4352 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 4346 4358 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 4358 4364 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4358 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 4364 4370 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4364 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 4358 4370 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart53
