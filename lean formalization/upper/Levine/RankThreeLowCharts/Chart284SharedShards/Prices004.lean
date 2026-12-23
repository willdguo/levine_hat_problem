import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart284
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds RankThreeCachedPrices.test 18898 18904 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18898 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 18904 18910 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18904 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 18898 18910 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart284
