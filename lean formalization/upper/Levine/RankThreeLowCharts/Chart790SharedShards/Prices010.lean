import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart790
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds RankThreeCachedPrices.test 41043 41049 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41043 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 41049 41055 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41049 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 41043 41055 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart790
