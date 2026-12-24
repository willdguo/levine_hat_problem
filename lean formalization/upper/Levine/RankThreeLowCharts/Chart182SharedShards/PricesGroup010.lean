import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 14530 14536 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14530 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 14536 14542 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14536 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 14530 14542 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 14542 14548 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14542 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 14548 14554 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14548 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 14542 14554 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 14554 14560 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14554 6 (by kernel_check_true)

private theorem tile32_1 : Holds RankThreeCachedPrices.test 14560 14566 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14560 6 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 14554 14566 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart182
