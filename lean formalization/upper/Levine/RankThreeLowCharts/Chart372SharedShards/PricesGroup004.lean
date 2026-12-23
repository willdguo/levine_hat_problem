import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart372
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 22482 22488 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22482 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 22488 22494 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22488 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 22482 22494 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 22494 22500 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22494 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 22500 22506 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22500 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 22494 22506 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 22506 22512 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22506 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 22512 22518 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22512 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 22506 22518 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart372
