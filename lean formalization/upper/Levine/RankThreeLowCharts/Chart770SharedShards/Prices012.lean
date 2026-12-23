import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart770
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 40250 40256 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40250 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 40256 40262 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40256 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 40250 40262 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart770
