import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart252
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 17216 17222 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17216 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 17222 17228 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17222 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 17216 17228 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart252
