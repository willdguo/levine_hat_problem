import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart313
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 20677 20683 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20677 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 20683 20689 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20683 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 20677 20689 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 20689 20695 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20689 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 20695 20701 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20695 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 20689 20701 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 20701 20707 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20701 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 20707 20713 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20707 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 20701 20713 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart313
