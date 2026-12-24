import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 25816 25822 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25816 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 25822 25828 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25822 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 25816 25828 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 25828 25834 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25828 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 25834 25840 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25834 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 25828 25840 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 25840 25846 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25840 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 25846 25852 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25846 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 25840 25852 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart437
