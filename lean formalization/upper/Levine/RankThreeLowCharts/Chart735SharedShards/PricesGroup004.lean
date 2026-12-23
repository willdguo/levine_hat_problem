import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart735
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 39147 39153 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39147 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 39153 39159 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39153 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 39147 39159 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 39159 39165 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39159 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 39165 39171 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39165 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 39159 39171 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 39171 39177 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39171 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 39177 39183 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39177 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 39171 39183 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart735
