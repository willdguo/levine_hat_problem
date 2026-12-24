import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 25780 25786 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25780 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 25786 25792 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25786 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 25780 25792 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 25792 25798 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25792 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 25798 25804 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25798 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 25792 25804 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 25804 25810 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25804 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 25810 25816 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25810 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 25804 25816 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart437
