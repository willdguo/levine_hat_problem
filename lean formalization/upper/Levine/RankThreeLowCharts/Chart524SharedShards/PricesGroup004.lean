import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart524
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 32095 32101 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32095 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 32101 32107 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32101 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 32095 32107 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 32107 32113 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32107 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 32113 32119 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32113 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 32107 32119 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 32119 32125 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32119 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 32125 32131 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32125 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 32119 32131 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart524
