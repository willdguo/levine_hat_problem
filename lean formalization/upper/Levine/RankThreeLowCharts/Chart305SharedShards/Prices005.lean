import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart305
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds RankThreeCachedPrices.test 19609 19615 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19609 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 19615 19621 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19615 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 19609 19621 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart305
