import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart438
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds RankThreeCachedPrices.test 26437 26443 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26437 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 26443 26449 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26443 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 26437 26449 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart438
