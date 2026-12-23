import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart739
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 39623 39629 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39623 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 39629 39635 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39629 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 39623 39635 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 39635 39641 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39635 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 39641 39647 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39641 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 39635 39647 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 39647 39653 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39647 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 39653 39659 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39653 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 39647 39659 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart739
