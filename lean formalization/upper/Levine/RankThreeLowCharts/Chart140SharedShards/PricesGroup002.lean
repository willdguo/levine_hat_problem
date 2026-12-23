import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart140
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 12092 12098 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12092 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 12098 12104 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12098 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 12092 12104 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 12104 12110 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12104 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 12110 12116 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12110 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 12104 12116 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 12116 12122 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12116 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 12122 12128 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12122 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 12116 12128 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart140
