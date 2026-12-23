import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart500
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 30547 30553 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 30547 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 30553 30559 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 30553 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 30547 30559 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

end Levine.RankThreeLowCharts.Chart500
