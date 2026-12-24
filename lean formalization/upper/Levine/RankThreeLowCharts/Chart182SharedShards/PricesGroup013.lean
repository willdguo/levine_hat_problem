import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile39_0 : Holds RankThreeCachedPrices.test 14638 14644 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14638 6 (by kernel_check_true)

private theorem tile39_1 : Holds RankThreeCachedPrices.test 14644 14650 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14644 6 (by kernel_check_true)

theorem pricesRange39 : Holds RankThreeCachedPrices.test 14638 14650 :=
  (SpaceCensus.CensusTable.join tile39_0 tile39_1)

private theorem tile40_0 : Holds RankThreeCachedPrices.test 14650 14656 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14650 6 (by kernel_check_true)

private theorem tile40_1 : Holds RankThreeCachedPrices.test 14656 14662 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14656 6 (by kernel_check_true)

theorem pricesRange40 : Holds RankThreeCachedPrices.test 14650 14662 :=
  (SpaceCensus.CensusTable.join tile40_0 tile40_1)

private theorem tile41_0 : Holds RankThreeCachedPrices.test 14662 14668 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14662 6 (by kernel_check_true)

private theorem tile41_1 : Holds RankThreeCachedPrices.test 14668 14674 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14668 6 (by kernel_check_true)

theorem pricesRange41 : Holds RankThreeCachedPrices.test 14662 14674 :=
  (SpaceCensus.CensusTable.join tile41_0 tile41_1)

end Levine.RankThreeLowCharts.Chart182
