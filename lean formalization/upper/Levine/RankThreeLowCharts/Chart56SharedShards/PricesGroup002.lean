import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart56
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 5374 5380 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5374 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 5380 5386 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5380 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 5374 5386 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 5386 5392 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5386 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 5392 5398 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5392 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 5386 5398 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 5398 5404 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5398 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 5404 5410 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5404 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 5398 5410 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart56
