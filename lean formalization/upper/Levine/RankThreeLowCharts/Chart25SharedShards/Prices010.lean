import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart25
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds RankThreeCachedPrices.test 2902 2908 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2902 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 2908 2914 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2908 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 2902 2914 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart25
