import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart59
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile23_0 : Holds RankThreeCachedPrices.test 6460 6466 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6460 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 6466 6472 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6466 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 6460 6472 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart59
