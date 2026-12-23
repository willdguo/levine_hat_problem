import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart631
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 35666 35672 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35666 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 35672 35678 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35672 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 35666 35678 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 35678 35684 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35678 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 35684 35690 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35684 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 35678 35690 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 35690 35696 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35690 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 35696 35702 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35696 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 35690 35702 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart631
