import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart45
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds RankThreeCachedPrices.test 3656 3662 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3656 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 3662 3668 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3662 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 3656 3668 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart45
