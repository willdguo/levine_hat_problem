import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart562
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 33429 33435 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33429 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 33435 33441 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33435 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 33429 33441 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart562
