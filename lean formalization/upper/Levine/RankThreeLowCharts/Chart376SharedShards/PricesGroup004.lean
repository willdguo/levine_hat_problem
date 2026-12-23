import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart376
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 22837 22843 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22837 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 22843 22849 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22843 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 22837 22849 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 22849 22855 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22849 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 22855 22861 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22855 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 22849 22861 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 22861 22867 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22861 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 22867 22873 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22867 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 22861 22873 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart376
