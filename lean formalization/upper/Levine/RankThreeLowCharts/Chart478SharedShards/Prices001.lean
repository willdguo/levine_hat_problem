import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart478
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds RankThreeCachedPrices.test 29196 29202 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 29196 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 29202 29208 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 29202 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 29196 29208 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart478
