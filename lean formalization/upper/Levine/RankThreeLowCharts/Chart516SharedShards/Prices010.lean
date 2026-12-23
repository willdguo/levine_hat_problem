import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart516
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds RankThreeCachedPrices.test 31058 31060 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31058 2 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 31058 31060 :=
  tile10_0

end Levine.RankThreeLowCharts.Chart516
