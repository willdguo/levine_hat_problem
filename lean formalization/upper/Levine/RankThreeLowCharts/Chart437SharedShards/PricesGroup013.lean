import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile39_0 : Holds RankThreeCachedPrices.test 26176 26182 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26176 6 (by kernel_check_true)

private theorem tile39_1 : Holds RankThreeCachedPrices.test 26182 26188 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26182 6 (by kernel_check_true)

theorem pricesRange39 : Holds RankThreeCachedPrices.test 26176 26188 :=
  (SpaceCensus.CensusTable.join tile39_0 tile39_1)

private theorem tile40_0 : Holds RankThreeCachedPrices.test 26188 26194 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26188 6 (by kernel_check_true)

private theorem tile40_1 : Holds RankThreeCachedPrices.test 26194 26200 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26194 6 (by kernel_check_true)

theorem pricesRange40 : Holds RankThreeCachedPrices.test 26188 26200 :=
  (SpaceCensus.CensusTable.join tile40_0 tile40_1)

private theorem tile41_0 : Holds RankThreeCachedPrices.test 26200 26206 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26200 6 (by kernel_check_true)

private theorem tile41_1 : Holds RankThreeCachedPrices.test 26206 26212 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26206 6 (by kernel_check_true)

theorem pricesRange41 : Holds RankThreeCachedPrices.test 26200 26212 :=
  (SpaceCensus.CensusTable.join tile41_0 tile41_1)

end Levine.RankThreeLowCharts.Chart437
