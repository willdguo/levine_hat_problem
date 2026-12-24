import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile39_0 : Holds RankThreeCachedPrices.test 8226 8232 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8226 6 (by kernel_check_true)

private theorem tile39_1 : Holds RankThreeCachedPrices.test 8232 8238 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8232 6 (by kernel_check_true)

theorem pricesRange39 : Holds RankThreeCachedPrices.test 8226 8238 :=
  (SpaceCensus.CensusTable.join tile39_0 tile39_1)

private theorem tile40_0 : Holds RankThreeCachedPrices.test 8238 8244 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8238 6 (by kernel_check_true)

private theorem tile40_1 : Holds RankThreeCachedPrices.test 8244 8250 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8244 6 (by kernel_check_true)

theorem pricesRange40 : Holds RankThreeCachedPrices.test 8238 8250 :=
  (SpaceCensus.CensusTable.join tile40_0 tile40_1)

private theorem tile41_0 : Holds RankThreeCachedPrices.test 8250 8256 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8250 6 (by kernel_check_true)

private theorem tile41_1 : Holds RankThreeCachedPrices.test 8256 8262 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8256 6 (by kernel_check_true)

theorem pricesRange41 : Holds RankThreeCachedPrices.test 8250 8262 :=
  (SpaceCensus.CensusTable.join tile41_0 tile41_1)

end Levine.RankThreeLowCharts.Chart78
