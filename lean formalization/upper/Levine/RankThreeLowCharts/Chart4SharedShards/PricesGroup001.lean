import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart4
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 450 456 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 450 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 456 462 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 456 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 450 462 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 462 468 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 462 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 468 474 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 468 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 462 474 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 474 480 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 474 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 480 486 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 480 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 474 486 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart4
