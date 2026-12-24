import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 7290 7296 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7290 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 7296 7302 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7296 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 7290 7302 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 7302 7308 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7302 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 7308 7314 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7308 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 7302 7314 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 7314 7320 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7314 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 7320 7326 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7320 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 7314 7326 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart77
