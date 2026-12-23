import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart197
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 16408 16414 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16408 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 16414 16420 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16414 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 16408 16420 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 16420 16426 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16420 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 16426 16432 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16426 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 16420 16432 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 16432 16438 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16432 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 16438 16444 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16438 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 16432 16444 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart197
