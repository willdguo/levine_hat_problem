import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart438
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 26485 26491 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26485 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 26491 26497 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26491 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 26485 26497 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart438
