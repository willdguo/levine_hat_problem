import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart197
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 16300 16306 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16300 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 16306 16312 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16306 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 16300 16312 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 16312 16318 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16312 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 16318 16324 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16318 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 16312 16324 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 16324 16330 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16324 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 16330 16336 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16330 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 16324 16336 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart197
