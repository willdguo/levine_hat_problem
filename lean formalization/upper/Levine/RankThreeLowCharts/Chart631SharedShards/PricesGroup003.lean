import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart631
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 35738 35744 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35738 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 35744 35750 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35744 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 35738 35750 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 35750 35756 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35750 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 35756 35762 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35756 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 35750 35762 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 35762 35768 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35762 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 35768 35774 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35768 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 35762 35774 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart631
