import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart304
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds RankThreeCachedPrices.test 19323 19329 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19323 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 19329 19335 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19329 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 19323 19335 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart304
