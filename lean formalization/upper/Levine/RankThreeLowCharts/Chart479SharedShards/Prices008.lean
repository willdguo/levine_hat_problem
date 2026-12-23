import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart479
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds RankThreeCachedPrices.test 29335 29341 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 29335 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 29341 29347 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 29341 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 29335 29347 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart479
