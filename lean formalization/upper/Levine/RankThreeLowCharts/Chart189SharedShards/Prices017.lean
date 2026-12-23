import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart189
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile17_0 : Holds RankThreeCachedPrices.test 15791 15792 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15791 1 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 15791 15792 :=
  tile17_0

end Levine.RankThreeLowCharts.Chart189
