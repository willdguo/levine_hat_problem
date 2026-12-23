import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1298
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile19_0 : Holds RankThreeCachedPrices.test 48775 48781 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 48775 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 48781 48787 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 48781 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 48775 48787 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

end Levine.RankThreeLowCharts.Chart1298
