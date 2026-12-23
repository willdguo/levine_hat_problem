import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart524
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 32023 32029 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32023 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 32029 32035 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32029 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 32023 32035 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 32035 32041 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32035 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 32041 32047 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32041 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 32035 32047 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 32047 32053 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32047 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 32053 32059 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32053 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 32047 32059 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart524
