import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart88
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 9376 9382 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9376 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 9382 9388 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9382 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 9376 9388 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 9388 9394 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9388 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 9394 9400 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9394 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 9388 9400 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 9400 9406 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9400 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 9406 9412 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9406 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 9400 9412 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart88
