import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart44
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 3526 3532 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3526 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 3532 3538 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3532 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 3526 3538 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 3538 3544 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3538 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 3544 3550 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3544 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 3538 3550 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 3550 3556 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3550 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 3556 3562 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3556 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 3550 3562 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart44
