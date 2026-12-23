import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart84
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 9137 9143 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9137 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 9143 9149 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9143 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 9137 9149 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 9149 9155 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9149 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 9155 9161 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9155 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 9149 9161 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 9161 9167 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9161 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 9167 9173 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9167 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 9161 9173 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart84
