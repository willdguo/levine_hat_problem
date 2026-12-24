import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart2
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 198 204 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 198 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 204 210 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 204 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 198 210 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 210 216 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 210 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 216 222 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 216 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 210 222 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 222 228 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 222 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 228 234 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 228 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 222 234 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart2
