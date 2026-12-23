import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart633
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds RankThreeCachedPrices.test 36067 36071 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 36067 4 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 36067 36071 :=
  tile11_0

end Levine.RankThreeLowCharts.Chart633
