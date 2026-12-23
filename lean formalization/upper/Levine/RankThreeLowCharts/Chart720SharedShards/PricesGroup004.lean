import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart720
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 38452 38458 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38452 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 38458 38464 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38458 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 38452 38464 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 38464 38470 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38464 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 38470 38476 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38470 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 38464 38476 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 38476 38482 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38476 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 38482 38488 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38482 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 38476 38488 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart720
