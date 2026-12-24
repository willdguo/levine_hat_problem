import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart465
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 28101 28107 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28101 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 28107 28113 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28107 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 28101 28113 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 28113 28119 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28113 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 28119 28125 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28119 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 28113 28125 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 28125 28131 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28125 6 (by kernel_check_true)

private theorem tile32_1 : Holds RankThreeCachedPrices.test 28131 28137 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28131 6 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 28125 28137 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart465
