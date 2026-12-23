import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart120
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 11200 11206 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11200 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 11206 11212 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11206 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 11200 11212 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 11212 11218 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11212 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 11218 11224 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11218 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 11212 11224 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 11224 11230 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11224 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 11230 11236 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11230 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 11224 11236 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart120
