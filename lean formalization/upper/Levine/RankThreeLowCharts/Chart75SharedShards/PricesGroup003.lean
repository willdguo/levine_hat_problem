import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart75
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 6940 6946 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6940 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 6946 6952 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6946 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 6940 6952 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 6952 6958 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6952 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 6958 6964 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6958 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 6952 6964 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 6964 6970 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6964 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 6970 6976 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6970 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 6964 6976 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart75
