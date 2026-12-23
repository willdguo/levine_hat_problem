import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart261
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds RankThreeCachedPrices.test 17907 17913 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17907 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 17913 17919 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17913 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 17907 17919 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart261
