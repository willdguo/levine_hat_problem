import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart305
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds RankThreeCachedPrices.test 19561 19567 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19561 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 19567 19573 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19567 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 19561 19573 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart305
