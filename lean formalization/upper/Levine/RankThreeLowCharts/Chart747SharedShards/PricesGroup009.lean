import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart747
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 40045 40051 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40045 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 40051 40057 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40051 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 40045 40057 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 40057 40061 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40057 4 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 40057 40061 :=
  tile28_0

end Levine.RankThreeLowCharts.Chart747
