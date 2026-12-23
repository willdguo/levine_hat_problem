import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart974
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 44041 44047 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44041 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 44047 44053 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44047 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 44041 44053 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 44053 44059 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44053 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 44059 44065 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44059 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 44053 44065 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 44065 44071 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44065 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 44071 44077 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44071 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 44065 44077 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart974
