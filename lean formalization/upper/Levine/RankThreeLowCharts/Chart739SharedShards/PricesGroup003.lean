import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart739
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 39479 39485 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39479 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 39485 39491 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39485 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 39479 39491 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 39491 39497 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39491 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 39497 39503 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39497 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 39491 39503 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 39503 39509 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39503 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 39509 39515 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39509 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 39503 39515 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart739
