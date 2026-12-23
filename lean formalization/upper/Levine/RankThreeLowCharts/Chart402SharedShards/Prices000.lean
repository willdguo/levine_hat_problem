import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart402
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 23510 23516 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23510 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 23516 23522 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23516 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 23510 23522 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart402
