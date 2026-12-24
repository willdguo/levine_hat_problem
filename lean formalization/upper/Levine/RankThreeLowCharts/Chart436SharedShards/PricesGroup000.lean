import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 25041 25047 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25041 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 25047 25053 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25047 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 25041 25053 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 25053 25059 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25053 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 25059 25065 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25059 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 25053 25065 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 25065 25071 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25065 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 25071 25077 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25071 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 25065 25077 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart436
