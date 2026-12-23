import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart445
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds RankThreeCachedPrices.test 27205 27210 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27205 5 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 27205 27210 :=
  tile11_0

end Levine.RankThreeLowCharts.Chart445
