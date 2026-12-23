import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart24
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds RankThreeCachedPrices.test 2692 2698 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2692 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 2698 2704 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2698 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 2692 2704 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart24
