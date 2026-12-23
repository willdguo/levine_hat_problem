import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart174
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 13748 13754 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13748 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 13754 13760 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13754 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 13748 13760 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 13760 13766 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13760 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 13766 13772 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13766 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 13760 13772 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 13772 13778 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13772 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 13778 13784 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13778 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 13772 13784 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart174
