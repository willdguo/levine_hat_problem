import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart25
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds RankThreeCachedPrices.test 2830 2836 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2830 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 2836 2842 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2836 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 2830 2842 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart25
