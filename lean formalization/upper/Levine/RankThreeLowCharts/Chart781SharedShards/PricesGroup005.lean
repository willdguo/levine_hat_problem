import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart781
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 40583 40589 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40583 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 40589 40595 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40589 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 40583 40595 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 40595 40601 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40595 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 40601 40607 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40601 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 40595 40607 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 40607 40613 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40607 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 40613 40619 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40613 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 40607 40619 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart781
