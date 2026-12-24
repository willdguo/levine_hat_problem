import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile36_0 : Holds RankThreeCachedPrices.test 25473 25479 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25473 6 (by kernel_check_true)

private theorem tile36_1 : Holds RankThreeCachedPrices.test 25479 25485 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25479 6 (by kernel_check_true)

theorem pricesRange36 : Holds RankThreeCachedPrices.test 25473 25485 :=
  (SpaceCensus.CensusTable.join tile36_0 tile36_1)

private theorem tile37_0 : Holds RankThreeCachedPrices.test 25485 25491 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25485 6 (by kernel_check_true)

private theorem tile37_1 : Holds RankThreeCachedPrices.test 25491 25497 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25491 6 (by kernel_check_true)

theorem pricesRange37 : Holds RankThreeCachedPrices.test 25485 25497 :=
  (SpaceCensus.CensusTable.join tile37_0 tile37_1)

private theorem tile38_0 : Holds RankThreeCachedPrices.test 25497 25503 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25497 6 (by kernel_check_true)

private theorem tile38_1 : Holds RankThreeCachedPrices.test 25503 25509 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25503 6 (by kernel_check_true)

theorem pricesRange38 : Holds RankThreeCachedPrices.test 25497 25509 :=
  (SpaceCensus.CensusTable.join tile38_0 tile38_1)

end Levine.RankThreeLowCharts.Chart436
