import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart44
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 3634 3640 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3634 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 3640 3644 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3640 4 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 3634 3644 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

end Levine.RankThreeLowCharts.Chart44
