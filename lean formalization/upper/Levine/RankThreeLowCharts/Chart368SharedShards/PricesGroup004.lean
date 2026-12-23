import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart368
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 21400 21406 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21400 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 21406 21412 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21406 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 21400 21412 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 21412 21418 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21412 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 21418 21424 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21418 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 21412 21424 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 21424 21430 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21424 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 21430 21436 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21430 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 21424 21436 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart368
