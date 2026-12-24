import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart465
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 27813 27819 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27813 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 27819 27825 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27819 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 27813 27825 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 27825 27831 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27825 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 27831 27837 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27831 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 27825 27837 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 27837 27843 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27837 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 27843 27849 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27843 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 27837 27849 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart465
