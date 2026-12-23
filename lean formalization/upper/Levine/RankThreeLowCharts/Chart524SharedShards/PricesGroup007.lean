import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart524
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 32203 32209 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32203 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 32209 32215 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32209 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 32203 32215 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 32215 32221 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32215 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 32221 32227 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32221 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 32215 32227 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 32227 32233 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32227 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 32233 32239 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32233 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 32227 32239 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart524
