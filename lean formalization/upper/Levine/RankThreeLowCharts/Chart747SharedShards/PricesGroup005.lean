import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart747
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 39901 39907 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39901 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 39907 39913 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39907 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 39901 39913 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 39913 39919 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39913 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 39919 39925 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39919 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 39913 39925 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 39925 39931 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39925 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 39931 39937 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39931 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 39925 39937 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart747
