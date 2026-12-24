import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart54
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 4729 4735 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4729 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 4735 4741 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4735 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 4729 4741 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 4741 4747 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4741 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 4747 4753 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4747 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 4741 4753 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 4753 4759 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4753 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 4759 4765 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4759 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 4753 4765 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart54
