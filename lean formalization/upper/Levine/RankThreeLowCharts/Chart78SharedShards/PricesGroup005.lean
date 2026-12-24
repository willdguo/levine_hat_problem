import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 7938 7944 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7938 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 7944 7950 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7944 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 7938 7950 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 7950 7956 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7950 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 7956 7962 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7956 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 7950 7962 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 7962 7968 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7962 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 7968 7974 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7968 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 7962 7974 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart78
