import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart9
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 1780 1786 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1780 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 1786 1792 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1786 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 1780 1792 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 1792 1798 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1792 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 1798 1804 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1798 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 1792 1804 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 1804 1810 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1804 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 1810 1816 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1810 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 1804 1816 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart9
