import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1075
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds RankThreeCachedPrices.test 45701 45707 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45701 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 45707 45713 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45707 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 45701 45713 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

end Levine.RankThreeLowCharts.Chart1075
