import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart261
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 17787 17793 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17787 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 17793 17799 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17793 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 17787 17799 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart261
