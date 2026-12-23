import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart45
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds RankThreeCachedPrices.test 3836 3842 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3836 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 3842 3848 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3842 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 3836 3848 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

end Levine.RankThreeLowCharts.Chart45
