import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1298
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile17_0 : Holds RankThreeCachedPrices.test 48751 48757 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 48751 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 48757 48763 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 48757 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 48751 48763 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart1298
