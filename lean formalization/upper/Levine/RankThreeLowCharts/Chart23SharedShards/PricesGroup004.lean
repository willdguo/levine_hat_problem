import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart23
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 2426 2432 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2426 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 2432 2438 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2432 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 2426 2438 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 2438 2444 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2438 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 2444 2450 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2444 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 2438 2450 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 2450 2456 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2450 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 2456 2462 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2456 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 2450 2462 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart23
