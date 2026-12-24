import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart83
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 8559 8565 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8559 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 8565 8571 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8565 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 8559 8571 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 8571 8577 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8571 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 8577 8583 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8577 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 8571 8583 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 8583 8589 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8583 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 8589 8595 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8589 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 8583 8595 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart83
