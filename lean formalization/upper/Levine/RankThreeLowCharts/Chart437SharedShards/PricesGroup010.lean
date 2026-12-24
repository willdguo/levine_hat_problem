import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 26068 26074 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26068 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 26074 26080 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26074 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 26068 26080 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 26080 26086 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26080 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 26086 26092 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26086 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 26080 26092 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 26092 26098 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26092 6 (by kernel_check_true)

private theorem tile32_1 : Holds RankThreeCachedPrices.test 26098 26104 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26098 6 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 26092 26104 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart437
