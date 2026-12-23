import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart571
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 33881 33887 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33881 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 33887 33893 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33887 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 33881 33893 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 33893 33899 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33893 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 33899 33905 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33899 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 33893 33905 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 33905 33911 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33905 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 33911 33917 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33911 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 33905 33917 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart571
