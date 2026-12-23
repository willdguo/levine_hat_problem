import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart371
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 22159 22165 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22159 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 22165 22171 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22165 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 22159 22171 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 22171 22177 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22171 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 22177 22183 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22177 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 22171 22183 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 22183 22189 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22183 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 22189 22195 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22189 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 22183 22195 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart371
