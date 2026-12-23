import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart75
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 7012 7018 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7012 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 7018 7024 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7018 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 7012 7024 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 7024 7030 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7024 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 7030 7036 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7030 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 7024 7036 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 7036 7042 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7036 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 7042 7048 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7042 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 7036 7048 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart75
