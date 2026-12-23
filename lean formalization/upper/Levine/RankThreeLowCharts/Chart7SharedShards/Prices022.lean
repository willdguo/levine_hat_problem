import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart7
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile22_0 : Holds RankThreeCachedPrices.test 1610 1616 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1610 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 1616 1622 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1616 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 1610 1622 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

end Levine.RankThreeLowCharts.Chart7
