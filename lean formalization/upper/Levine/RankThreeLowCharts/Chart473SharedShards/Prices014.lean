import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart473
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile14_0 : Holds RankThreeCachedPrices.test 29023 29029 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 29023 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 29029 29035 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 29029 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 29023 29035 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart473
