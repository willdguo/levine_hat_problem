import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart57
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 5908 5914 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5908 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 5914 5920 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5914 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 5908 5920 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 5920 5926 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5920 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 5926 5932 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5926 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 5920 5932 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 5932 5938 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5932 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 5938 5944 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5938 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 5932 5944 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart57
