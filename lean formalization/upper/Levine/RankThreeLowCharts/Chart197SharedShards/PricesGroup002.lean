import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart197
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 16372 16378 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16372 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 16378 16384 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16378 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 16372 16384 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 16384 16390 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16384 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 16390 16396 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16390 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 16384 16396 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 16396 16402 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16396 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 16402 16408 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16402 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 16396 16408 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart197
