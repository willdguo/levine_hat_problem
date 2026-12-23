import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1036
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 45317 45323 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45317 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 45323 45324 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45323 1 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 45317 45324 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart1036
