import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart575
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds RankThreeCachedPrices.test 34382 34388 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34382 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 34388 34394 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34388 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 34382 34394 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart575
