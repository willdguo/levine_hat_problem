import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart190
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds RankThreeCachedPrices.test 15984 15990 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15984 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 15990 15996 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15990 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 15984 15996 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

end Levine.RankThreeLowCharts.Chart190
