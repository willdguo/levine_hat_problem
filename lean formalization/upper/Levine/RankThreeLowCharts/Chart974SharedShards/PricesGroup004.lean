import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart974
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 44113 44119 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44113 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 44119 44125 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44119 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 44113 44125 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 44125 44131 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44125 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 44131 44137 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44131 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 44125 44137 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 44137 44143 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44137 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 44143 44149 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44143 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 44137 44149 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart974
