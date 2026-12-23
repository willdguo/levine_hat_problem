import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart189
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile14_0 : Holds RankThreeCachedPrices.test 15755 15761 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15755 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 15761 15767 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15761 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 15755 15767 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart189
