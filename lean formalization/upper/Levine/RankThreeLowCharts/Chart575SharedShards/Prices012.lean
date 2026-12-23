import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart575
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 34406 34412 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34406 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 34412 34418 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34412 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 34406 34418 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart575
