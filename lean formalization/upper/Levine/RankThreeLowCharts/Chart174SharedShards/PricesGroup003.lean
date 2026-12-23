import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart174
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 13784 13790 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13784 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 13790 13796 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13790 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 13784 13796 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 13796 13802 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13796 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 13802 13808 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13802 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 13796 13808 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 13808 13814 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13808 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 13814 13820 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13814 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 13808 13820 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart174
