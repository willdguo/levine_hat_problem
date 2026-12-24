import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart4
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 666 672 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 666 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 672 678 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 672 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 666 678 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 678 684 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 678 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 684 690 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 684 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 678 690 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 690 696 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 690 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 696 702 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 696 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 690 702 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart4
