import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart9
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 1744 1750 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1744 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 1750 1756 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1750 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 1744 1756 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 1756 1762 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1756 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 1762 1768 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1762 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 1756 1768 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 1768 1774 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1768 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 1774 1780 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1774 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 1768 1780 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart9
