import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart790
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds RankThreeCachedPrices.test 41055 41061 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41055 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 41061 41067 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41061 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 41055 41067 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart790
