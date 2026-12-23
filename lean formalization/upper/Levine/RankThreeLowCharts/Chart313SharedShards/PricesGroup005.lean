import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart313
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 20785 20791 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20785 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 20791 20797 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20791 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 20785 20797 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 20797 20803 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20797 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 20803 20809 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20803 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 20797 20809 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 20809 20815 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20809 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 20815 20821 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20815 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 20809 20821 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart313
