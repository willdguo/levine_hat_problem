import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart174
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 13820 13826 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13820 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 13826 13832 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13826 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 13820 13832 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 13832 13838 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13832 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 13838 13844 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13838 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 13832 13844 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 13844 13850 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13844 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 13850 13856 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13850 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 13844 13856 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart174
