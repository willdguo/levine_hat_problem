import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart571
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 33809 33815 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33809 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 33815 33821 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33815 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 33809 33821 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 33821 33827 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33821 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 33827 33833 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33827 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 33821 33833 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 33833 33839 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33833 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 33839 33845 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33839 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 33833 33845 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart571
