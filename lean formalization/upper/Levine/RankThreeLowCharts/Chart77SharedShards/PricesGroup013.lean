import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile39_0 : Holds RankThreeCachedPrices.test 7650 7656 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7650 6 (by kernel_check_true)

private theorem tile39_1 : Holds RankThreeCachedPrices.test 7656 7662 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7656 6 (by kernel_check_true)

theorem pricesRange39 : Holds RankThreeCachedPrices.test 7650 7662 :=
  (SpaceCensus.CensusTable.join tile39_0 tile39_1)

private theorem tile40_0 : Holds RankThreeCachedPrices.test 7662 7668 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7662 6 (by kernel_check_true)

private theorem tile40_1 : Holds RankThreeCachedPrices.test 7668 7674 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7668 6 (by kernel_check_true)

theorem pricesRange40 : Holds RankThreeCachedPrices.test 7662 7674 :=
  (SpaceCensus.CensusTable.join tile40_0 tile40_1)

private theorem tile41_0 : Holds RankThreeCachedPrices.test 7674 7680 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7674 6 (by kernel_check_true)

private theorem tile41_1 : Holds RankThreeCachedPrices.test 7680 7686 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7680 6 (by kernel_check_true)

theorem pricesRange41 : Holds RankThreeCachedPrices.test 7674 7686 :=
  (SpaceCensus.CensusTable.join tile41_0 tile41_1)

end Levine.RankThreeLowCharts.Chart77
