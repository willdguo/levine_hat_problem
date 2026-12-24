import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart4
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 594 600 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 594 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 600 606 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 600 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 594 606 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 606 612 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 606 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 612 618 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 612 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 606 618 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 618 624 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 618 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 624 630 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 624 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 618 630 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart4
