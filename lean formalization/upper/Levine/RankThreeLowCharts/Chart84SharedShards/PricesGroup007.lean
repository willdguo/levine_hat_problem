import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart84
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 9209 9215 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9209 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 9215 9221 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9215 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 9209 9221 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 9221 9227 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9221 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 9227 9233 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9227 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 9221 9233 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 9233 9239 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9233 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 9239 9245 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9239 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 9233 9245 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart84
