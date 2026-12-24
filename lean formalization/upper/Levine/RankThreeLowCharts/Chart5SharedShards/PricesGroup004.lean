import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart5
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 960 966 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 960 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 966 972 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 966 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 960 972 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 972 978 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 972 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 978 984 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 978 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 972 984 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 984 990 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 984 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 990 996 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 990 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 984 996 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart5
