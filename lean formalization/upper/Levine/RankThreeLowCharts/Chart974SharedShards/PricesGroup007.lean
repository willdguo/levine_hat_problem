import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart974
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 44221 44227 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44221 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 44227 44233 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44227 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 44221 44233 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 44233 44239 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44233 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 44239 44245 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44239 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 44233 44245 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 44245 44251 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44245 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 44251 44256 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44251 5 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 44245 44256 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart974
