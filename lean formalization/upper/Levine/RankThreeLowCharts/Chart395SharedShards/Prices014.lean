import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart395
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile14_0 : Holds RankThreeCachedPrices.test 23502 23506 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23502 4 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 23502 23506 :=
  tile14_0

end Levine.RankThreeLowCharts.Chart395
