import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart811
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 41825 41830 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41825 5 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 41825 41830 :=
  tile21_0

end Levine.RankThreeLowCharts.Chart811
