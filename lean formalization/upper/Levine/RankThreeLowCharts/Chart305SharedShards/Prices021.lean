import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart305
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 19801 19807 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19801 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 19807 19809 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19807 2 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 19801 19809 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

end Levine.RankThreeLowCharts.Chart305
