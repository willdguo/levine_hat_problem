import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1036
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds RankThreeCachedPrices.test 45305 45311 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45305 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 45311 45317 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45311 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 45305 45317 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart1036
