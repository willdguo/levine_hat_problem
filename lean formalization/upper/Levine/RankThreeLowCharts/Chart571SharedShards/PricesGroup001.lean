import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart571
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 33773 33779 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33773 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 33779 33785 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33779 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 33773 33785 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 33785 33791 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33785 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 33791 33797 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33791 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 33785 33797 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 33797 33803 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33797 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 33803 33809 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33803 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 33797 33809 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart571
