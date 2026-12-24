import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart56
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 5554 5560 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5554 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 5560 5566 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5560 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 5554 5566 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 5566 5572 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5566 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 5572 5578 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5572 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 5566 5578 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 5578 5584 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5578 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 5584 5590 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5584 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 5578 5590 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart56
