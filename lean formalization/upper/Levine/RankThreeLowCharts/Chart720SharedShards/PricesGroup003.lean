import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart720
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 38416 38422 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38416 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 38422 38428 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38422 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 38416 38428 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 38428 38434 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38428 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 38434 38440 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38434 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 38428 38440 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 38440 38446 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38440 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 38446 38452 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38446 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 38440 38452 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart720
