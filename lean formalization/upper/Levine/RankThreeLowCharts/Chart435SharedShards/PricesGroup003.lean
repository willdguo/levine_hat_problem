import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart435
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 24689 24695 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24689 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 24695 24701 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24695 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 24689 24701 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 24701 24707 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24701 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 24707 24713 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24707 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 24701 24713 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 24713 24719 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24713 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 24719 24725 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24719 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 24713 24725 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart435
