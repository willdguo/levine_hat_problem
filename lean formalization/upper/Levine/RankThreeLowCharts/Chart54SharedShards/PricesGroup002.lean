import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart54
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 4621 4627 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4621 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 4627 4633 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4627 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 4621 4633 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 4633 4639 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4633 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 4639 4645 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4639 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 4633 4645 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 4645 4651 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4645 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 4651 4657 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4651 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 4645 4657 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart54
