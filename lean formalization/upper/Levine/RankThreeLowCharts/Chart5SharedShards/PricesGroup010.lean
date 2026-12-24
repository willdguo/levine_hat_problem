import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart5
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 1176 1182 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1176 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 1182 1188 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1182 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 1176 1188 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 1188 1194 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1188 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 1194 1200 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1194 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 1188 1200 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 1200 1206 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1200 6 (by kernel_check_true)

private theorem tile32_1 : Holds RankThreeCachedPrices.test 1206 1212 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1206 6 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 1200 1212 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart5
