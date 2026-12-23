import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart550
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 32543 32549 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32543 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 32549 32555 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32549 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 32543 32555 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 32555 32561 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32555 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 32561 32567 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32561 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 32555 32567 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 32567 32573 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32567 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 32573 32579 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32573 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 32567 32579 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart550
