import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart524
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 32131 32137 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32131 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 32137 32143 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32137 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 32131 32143 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 32143 32149 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32143 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 32149 32155 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32149 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 32143 32155 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 32155 32161 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32155 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 32161 32167 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32161 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 32155 32167 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart524
