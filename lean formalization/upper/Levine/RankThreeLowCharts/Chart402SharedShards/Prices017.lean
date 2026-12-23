import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart402
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile17_0 : Holds RankThreeCachedPrices.test 23714 23719 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23714 5 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 23714 23719 :=
  tile17_0

end Levine.RankThreeLowCharts.Chart402
