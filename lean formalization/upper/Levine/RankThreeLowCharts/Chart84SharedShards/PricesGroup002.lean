import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart84
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 9029 9035 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9029 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 9035 9041 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9035 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 9029 9041 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 9041 9047 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9041 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 9047 9053 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9047 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 9041 9053 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 9053 9059 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9053 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 9059 9065 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9059 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 9053 9065 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart84
