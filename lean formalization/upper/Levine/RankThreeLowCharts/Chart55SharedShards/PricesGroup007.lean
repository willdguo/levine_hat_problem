import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart55
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 5182 5188 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5182 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 5188 5194 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5188 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 5182 5194 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 5194 5200 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5194 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 5200 5206 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5200 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 5194 5206 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 5206 5212 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5206 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 5212 5218 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5212 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 5206 5218 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart55
