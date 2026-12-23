import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart372
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 22410 22416 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22410 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 22416 22422 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22416 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 22410 22422 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 22422 22428 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22422 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 22428 22434 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22428 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 22422 22434 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 22434 22440 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22434 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 22440 22446 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22440 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 22434 22446 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart372
