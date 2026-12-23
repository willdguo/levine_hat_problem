import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart720
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 38560 38566 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38560 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 38566 38572 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38566 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 38560 38572 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 38572 38578 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38572 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 38578 38584 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38578 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 38572 38584 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 38584 38590 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38584 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 38590 38596 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38590 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 38584 38596 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart720
