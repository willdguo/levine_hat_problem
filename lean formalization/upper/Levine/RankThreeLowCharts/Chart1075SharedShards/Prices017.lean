import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1075
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile17_0 : Holds RankThreeCachedPrices.test 45713 45716 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45713 3 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 45713 45716 :=
  tile17_0

end Levine.RankThreeLowCharts.Chart1075
