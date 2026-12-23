import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1086
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds RankThreeCachedPrices.test 45769 45775 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45769 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 45775 45777 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45775 2 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 45769 45777 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart1086
