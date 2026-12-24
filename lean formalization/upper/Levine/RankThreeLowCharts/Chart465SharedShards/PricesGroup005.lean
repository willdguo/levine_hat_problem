import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart465
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 27921 27927 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27921 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 27927 27933 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27927 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 27921 27933 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 27933 27939 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27933 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 27939 27945 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27939 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 27933 27945 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 27945 27951 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27945 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 27951 27957 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27951 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 27945 27957 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart465
