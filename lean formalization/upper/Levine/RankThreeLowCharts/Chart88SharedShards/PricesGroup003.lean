import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart88
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 9448 9454 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9448 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 9454 9460 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9454 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 9448 9460 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 9460 9466 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9460 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 9466 9472 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9466 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 9460 9472 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 9472 9478 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9472 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 9478 9484 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9478 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 9472 9484 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart88
