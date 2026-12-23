import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart790
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 41139 41144 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41139 5 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 41139 41144 :=
  tile18_0

end Levine.RankThreeLowCharts.Chart790
