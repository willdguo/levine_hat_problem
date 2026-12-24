import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 7542 7548 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7542 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 7548 7554 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7548 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 7542 7554 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 7554 7560 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7554 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 7560 7566 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7560 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 7554 7566 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 7566 7572 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7566 6 (by kernel_check_true)

private theorem tile32_1 : Holds RankThreeCachedPrices.test 7572 7578 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7572 6 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 7566 7578 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart77
