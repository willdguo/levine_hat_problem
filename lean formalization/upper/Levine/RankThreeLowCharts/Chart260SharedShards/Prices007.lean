import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart260
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds RankThreeCachedPrices.test 17663 17669 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17663 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 17669 17675 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 17669 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 17663 17675 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart260
