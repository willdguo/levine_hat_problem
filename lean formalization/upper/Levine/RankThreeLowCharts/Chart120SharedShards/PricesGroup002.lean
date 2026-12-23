import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart120
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 11272 11278 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11272 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 11278 11284 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11278 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 11272 11284 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 11284 11290 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11284 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 11290 11296 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11290 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 11284 11296 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 11296 11302 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11296 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 11302 11308 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11302 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 11296 11308 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart120
