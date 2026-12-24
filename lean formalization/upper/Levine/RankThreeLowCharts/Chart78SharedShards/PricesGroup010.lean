import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 8118 8124 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8118 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 8124 8130 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8124 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 8118 8130 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 8130 8136 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8130 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 8136 8142 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8136 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 8130 8142 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 8142 8148 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8142 6 (by kernel_check_true)

private theorem tile32_1 : Holds RankThreeCachedPrices.test 8148 8154 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8148 6 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 8142 8154 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart78
