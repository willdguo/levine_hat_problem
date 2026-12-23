import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart520
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 31353 31359 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31353 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 31359 31365 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31359 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 31353 31365 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 31365 31371 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31365 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 31371 31377 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31371 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 31365 31377 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 31377 31383 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31377 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 31383 31389 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31383 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 31377 31389 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart520
