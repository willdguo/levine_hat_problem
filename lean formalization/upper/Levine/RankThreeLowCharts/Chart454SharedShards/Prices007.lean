import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart454
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds RankThreeCachedPrices.test 27541 27547 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27541 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 27547 27553 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27547 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 27541 27553 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart454
