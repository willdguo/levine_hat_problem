import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart371
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 22123 22129 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22123 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 22129 22135 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22129 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 22123 22135 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 22135 22141 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22135 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 22141 22147 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22141 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 22135 22147 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 22147 22153 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22147 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 22153 22159 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22153 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 22147 22159 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart371
