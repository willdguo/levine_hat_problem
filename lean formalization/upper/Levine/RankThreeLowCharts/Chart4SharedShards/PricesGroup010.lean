import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart4
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 774 780 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 774 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 780 786 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 780 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 774 786 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 786 792 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 786 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 792 798 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 792 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 786 798 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 798 804 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 798 6 (by kernel_check_true)

private theorem tile32_1 : Holds RankThreeCachedPrices.test 804 810 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 804 6 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 798 810 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart4
