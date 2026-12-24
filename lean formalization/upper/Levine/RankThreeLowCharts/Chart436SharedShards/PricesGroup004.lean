import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 25185 25191 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25185 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 25191 25197 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25191 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 25185 25197 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 25197 25203 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25197 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 25203 25209 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25203 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 25197 25209 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 25209 25215 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25209 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 25215 25221 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25215 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 25209 25221 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart436
