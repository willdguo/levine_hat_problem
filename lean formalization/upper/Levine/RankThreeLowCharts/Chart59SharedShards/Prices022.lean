import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart59
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile22_0 : Holds RankThreeCachedPrices.test 6448 6454 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6448 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 6454 6460 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6454 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 6448 6460 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

end Levine.RankThreeLowCharts.Chart59
