import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile78_0 : Holds RankThreeCachedPrices.test 15106 15112 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15106 6 (by kernel_check_true)

private theorem tile78_1 : Holds RankThreeCachedPrices.test 15112 15118 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15112 6 (by kernel_check_true)

theorem pricesRange78 : Holds RankThreeCachedPrices.test 15106 15118 :=
  (SpaceCensus.CensusTable.join tile78_0 tile78_1)

private theorem tile79_0 : Holds RankThreeCachedPrices.test 15118 15124 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15118 6 (by kernel_check_true)

private theorem tile79_1 : Holds RankThreeCachedPrices.test 15124 15126 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15124 2 (by kernel_check_true)

theorem pricesRange79 : Holds RankThreeCachedPrices.test 15118 15126 :=
  (SpaceCensus.CensusTable.join tile79_0 tile79_1)

end Levine.RankThreeLowCharts.Chart182
