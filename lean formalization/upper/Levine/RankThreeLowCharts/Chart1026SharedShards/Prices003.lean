import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1026
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 45096 45102 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45096 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 45102 45108 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 45102 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 45096 45108 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart1026
