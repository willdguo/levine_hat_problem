import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 14242 14248 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14242 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 14248 14254 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14248 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 14242 14254 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 14254 14260 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14254 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 14260 14266 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14260 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 14254 14266 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 14266 14272 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14266 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 14272 14278 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14272 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 14266 14278 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart182
