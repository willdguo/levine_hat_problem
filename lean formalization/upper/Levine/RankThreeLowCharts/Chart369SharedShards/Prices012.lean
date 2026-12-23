import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart369
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 21815 21821 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21815 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 21821 21827 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21821 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 21815 21827 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart369
