import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart136
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 11567 11573 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11567 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 11573 11579 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11573 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 11567 11579 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 11579 11585 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11579 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 11585 11591 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11585 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 11579 11591 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 11591 11597 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11591 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 11597 11603 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11597 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 11591 11603 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart136
