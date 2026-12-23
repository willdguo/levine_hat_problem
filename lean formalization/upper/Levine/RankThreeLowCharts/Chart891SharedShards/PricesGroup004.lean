import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart891
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 42862 42868 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42862 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 42868 42874 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42868 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 42862 42874 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 42874 42880 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42874 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 42880 42886 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42880 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 42874 42886 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 42886 42892 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42886 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 42892 42898 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42892 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 42886 42898 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart891
