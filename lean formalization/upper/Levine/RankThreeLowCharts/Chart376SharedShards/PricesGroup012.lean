import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart376
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile36_0 : Holds RankThreeCachedPrices.test 23125 23130 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23125 5 (by kernel_check_true)

theorem pricesRange36 : Holds RankThreeCachedPrices.test 23125 23130 :=
  tile36_0

end Levine.RankThreeLowCharts.Chart376
