import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1075
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds RankThreeCachedPrices.test 45605 45611 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45605 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 45611 45617 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45611 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 45605 45617 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart1075
