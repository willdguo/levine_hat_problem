import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart7
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds RankThreeCachedPrices.test 1478 1484 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1478 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 1484 1490 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1484 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 1478 1490 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart7
