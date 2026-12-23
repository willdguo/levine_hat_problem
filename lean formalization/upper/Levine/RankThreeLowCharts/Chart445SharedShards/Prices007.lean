import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart445
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds RankThreeCachedPrices.test 27157 27163 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27157 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 27163 27169 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27163 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 27157 27169 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart445
