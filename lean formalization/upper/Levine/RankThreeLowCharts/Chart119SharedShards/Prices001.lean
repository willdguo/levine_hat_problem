import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart119
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds RankThreeCachedPrices.test 11169 11175 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11169 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 11175 11181 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11175 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 11169 11181 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart119
