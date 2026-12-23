import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart140
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 12344 12350 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12344 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 12350 12353 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12350 3 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 12344 12353 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

end Levine.RankThreeLowCharts.Chart140
