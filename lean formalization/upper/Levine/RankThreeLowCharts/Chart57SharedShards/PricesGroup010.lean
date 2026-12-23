import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart57
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 6088 6094 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6088 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 6094 6100 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6094 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 6088 6100 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 6100 6106 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6100 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 6106 6107 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6106 1 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 6100 6107 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

end Levine.RankThreeLowCharts.Chart57
