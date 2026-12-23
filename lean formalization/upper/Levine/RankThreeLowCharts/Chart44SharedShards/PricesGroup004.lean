import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart44
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 3418 3424 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3418 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 3424 3430 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3424 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 3418 3430 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 3430 3436 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3430 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 3436 3442 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3436 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 3430 3442 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 3442 3448 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3442 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 3448 3454 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3448 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 3442 3454 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart44
