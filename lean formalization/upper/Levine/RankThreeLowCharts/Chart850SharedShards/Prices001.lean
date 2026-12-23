import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart850
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds RankThreeCachedPrices.test 42264 42270 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42264 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 42270 42276 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42270 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 42264 42276 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart850
