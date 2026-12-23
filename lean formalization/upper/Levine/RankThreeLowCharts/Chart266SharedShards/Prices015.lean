import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart266
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 18495 18501 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18495 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 18501 18507 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18501 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 18495 18507 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart266
