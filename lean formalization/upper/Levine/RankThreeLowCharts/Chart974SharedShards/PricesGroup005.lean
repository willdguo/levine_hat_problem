import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart974
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 44149 44155 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44149 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 44155 44161 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44155 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 44149 44161 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 44161 44167 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44161 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 44167 44173 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44167 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 44161 44173 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 44173 44179 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44173 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 44179 44185 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44179 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 44173 44185 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart974
