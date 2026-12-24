import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart55
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 5038 5044 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5038 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 5044 5050 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5044 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 5038 5050 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 5050 5056 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5050 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 5056 5062 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5056 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 5050 5062 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 5062 5068 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5062 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 5068 5074 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5068 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 5062 5074 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart55
