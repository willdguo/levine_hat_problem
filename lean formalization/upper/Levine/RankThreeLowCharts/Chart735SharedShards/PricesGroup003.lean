import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart735
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 39111 39117 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39111 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 39117 39123 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39117 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 39111 39123 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 39123 39129 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39123 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 39129 39135 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39129 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 39123 39135 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 39135 39141 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39135 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 39141 39147 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39141 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 39135 39147 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart735
