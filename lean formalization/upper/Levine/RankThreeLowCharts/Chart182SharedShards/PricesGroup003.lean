import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 14278 14284 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14278 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 14284 14290 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14284 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 14278 14290 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 14290 14296 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14290 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 14296 14302 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14296 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 14290 14302 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 14302 14308 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14302 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 14308 14314 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14308 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 14302 14314 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart182
