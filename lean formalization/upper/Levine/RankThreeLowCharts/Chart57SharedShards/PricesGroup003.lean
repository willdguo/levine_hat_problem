import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart57
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 5836 5842 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5836 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 5842 5848 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5842 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 5836 5848 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 5848 5854 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5848 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 5854 5860 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5854 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 5848 5860 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 5860 5866 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5860 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 5866 5872 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5866 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 5860 5872 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart57
