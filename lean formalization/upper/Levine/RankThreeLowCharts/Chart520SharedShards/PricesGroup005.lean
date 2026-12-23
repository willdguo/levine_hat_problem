import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart520
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 31425 31431 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31425 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 31431 31437 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31431 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 31425 31437 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 31437 31443 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31437 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 31443 31449 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31443 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 31437 31449 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 31449 31455 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31449 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 31455 31461 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31455 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 31449 31461 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart520
