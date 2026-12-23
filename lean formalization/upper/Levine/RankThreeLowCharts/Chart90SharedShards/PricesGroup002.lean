import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart90
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 9962 9968 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9962 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 9968 9974 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9968 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 9962 9974 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 9974 9980 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9974 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 9980 9986 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9980 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 9974 9986 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 9986 9992 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9986 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 9992 9998 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9992 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 9986 9998 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart90
