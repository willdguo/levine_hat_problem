import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1257
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 47660 47666 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47660 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 47666 47672 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47666 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 47660 47672 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 47672 47678 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47672 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 47678 47684 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47678 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 47672 47684 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 47684 47690 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47684 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 47690 47696 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47690 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 47684 47696 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart1257
