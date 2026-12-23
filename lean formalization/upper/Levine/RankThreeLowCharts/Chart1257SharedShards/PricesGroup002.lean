import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1257
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 47588 47594 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47588 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 47594 47600 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47594 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 47588 47600 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 47600 47606 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47600 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 47606 47612 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47606 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 47600 47612 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 47612 47618 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47612 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 47618 47624 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47618 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 47612 47624 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart1257
