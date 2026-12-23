import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart739
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 39407 39413 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39407 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 39413 39419 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39413 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 39407 39419 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 39419 39425 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39419 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 39425 39431 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39425 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 39419 39431 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 39431 39437 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39431 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 39437 39443 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39437 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 39431 39443 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart739
