import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart31
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile14_0 : Holds RankThreeCachedPrices.test 3219 3225 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3219 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 3219 3225 :=
  tile14_0

end Levine.RankThreeLowCharts.Chart31
