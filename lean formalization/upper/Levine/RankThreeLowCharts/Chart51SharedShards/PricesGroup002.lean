import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart51
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 3996 4002 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3996 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 4002 4008 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4002 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 3996 4008 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 4008 4014 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4008 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 4014 4020 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4014 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 4008 4020 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 4020 4026 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4020 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 4026 4032 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4026 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 4020 4032 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart51
