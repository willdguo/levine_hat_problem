import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart706
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 37833 37839 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37833 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 37839 37845 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37839 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 37833 37845 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 37845 37851 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37845 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 37851 37857 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37851 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 37845 37857 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 37857 37863 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37857 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 37863 37869 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37863 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 37857 37869 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart706
