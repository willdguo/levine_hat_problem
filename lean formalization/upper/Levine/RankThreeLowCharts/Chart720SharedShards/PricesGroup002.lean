import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart720
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 38380 38386 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38380 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 38386 38392 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38386 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 38380 38392 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 38392 38398 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38392 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 38398 38404 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38398 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 38392 38404 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 38404 38410 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38404 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 38410 38416 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38410 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 38404 38416 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart720
