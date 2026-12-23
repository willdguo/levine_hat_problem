import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart368
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 21508 21514 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21508 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 21514 21520 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21514 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 21508 21520 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 21520 21526 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21520 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 21526 21532 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21526 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 21520 21532 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 21532 21538 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21532 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 21538 21544 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21538 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 21532 21544 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart368
