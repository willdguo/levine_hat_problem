import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart747
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 39793 39799 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39793 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 39799 39805 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39799 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 39793 39805 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 39805 39811 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39805 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 39811 39817 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39811 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 39805 39817 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 39817 39823 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39817 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 39823 39829 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39823 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 39817 39829 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart747
