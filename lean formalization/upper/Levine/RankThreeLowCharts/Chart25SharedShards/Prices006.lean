import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart25
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 2854 2860 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2854 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 2860 2866 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2860 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 2854 2866 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart25
