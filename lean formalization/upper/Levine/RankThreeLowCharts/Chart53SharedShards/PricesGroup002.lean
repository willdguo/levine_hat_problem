import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart53
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 4370 4376 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4370 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 4376 4382 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4376 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 4370 4382 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 4382 4388 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4382 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 4388 4394 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4388 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 4382 4394 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 4394 4400 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4394 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 4400 4406 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4400 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 4394 4406 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart53
