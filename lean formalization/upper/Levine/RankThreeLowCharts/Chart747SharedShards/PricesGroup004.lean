import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart747
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 39865 39871 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39865 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 39871 39877 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39871 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 39865 39877 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 39877 39883 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39877 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 39883 39889 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39883 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 39877 39889 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 39889 39895 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39889 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 39895 39901 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39895 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 39889 39901 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart747
