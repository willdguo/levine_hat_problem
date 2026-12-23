import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart7
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 1490 1496 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1490 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 1496 1502 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1496 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 1490 1502 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart7
