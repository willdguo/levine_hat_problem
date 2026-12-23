import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart747
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 39829 39835 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39829 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 39835 39841 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39835 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 39829 39841 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 39841 39847 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39841 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 39847 39853 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39847 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 39841 39853 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 39853 39859 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39853 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 39859 39865 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39859 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 39853 39865 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart747
