import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 7254 7260 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7254 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 7260 7266 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7260 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 7254 7266 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 7266 7272 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7266 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 7272 7278 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7272 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 7266 7278 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 7278 7284 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7278 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 7284 7290 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7284 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 7278 7290 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart77
