import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart13
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds RankThreeCachedPrices.test 1908 1914 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1908 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 1908 1914 :=
  tile4_0

end Levine.RankThreeLowCharts.Chart13
