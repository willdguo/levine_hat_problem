import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart376
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 22765 22771 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22765 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 22771 22777 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22771 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 22765 22777 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 22777 22783 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22777 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 22783 22789 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22783 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 22777 22789 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 22789 22795 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22789 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 22795 22801 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22795 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 22789 22801 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart376
