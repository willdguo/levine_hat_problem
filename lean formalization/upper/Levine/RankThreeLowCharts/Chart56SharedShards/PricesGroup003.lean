import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart56
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 5410 5416 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5410 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 5416 5422 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5416 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 5410 5422 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 5422 5428 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5422 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 5428 5434 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5428 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 5422 5434 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 5434 5440 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5434 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 5440 5446 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5440 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 5434 5446 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart56
