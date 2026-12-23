import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart706
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 38085 38089 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38085 4 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 38085 38089 :=
  tile27_0

end Levine.RankThreeLowCharts.Chart706
