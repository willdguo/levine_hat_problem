import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart99
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile14_0 : Holds RankThreeCachedPrices.test 10663 10669 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10663 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 10669 10675 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10669 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 10663 10675 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart99
