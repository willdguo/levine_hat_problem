import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile36_0 : Holds RankThreeCachedPrices.test 8190 8196 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8190 6 (by kernel_check_true)

private theorem tile36_1 : Holds RankThreeCachedPrices.test 8196 8202 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8196 6 (by kernel_check_true)

theorem pricesRange36 : Holds RankThreeCachedPrices.test 8190 8202 :=
  (SpaceCensus.CensusTable.join tile36_0 tile36_1)

private theorem tile37_0 : Holds RankThreeCachedPrices.test 8202 8208 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8202 6 (by kernel_check_true)

private theorem tile37_1 : Holds RankThreeCachedPrices.test 8208 8214 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8208 6 (by kernel_check_true)

theorem pricesRange37 : Holds RankThreeCachedPrices.test 8202 8214 :=
  (SpaceCensus.CensusTable.join tile37_0 tile37_1)

private theorem tile38_0 : Holds RankThreeCachedPrices.test 8214 8220 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8214 6 (by kernel_check_true)

private theorem tile38_1 : Holds RankThreeCachedPrices.test 8220 8226 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8220 6 (by kernel_check_true)

theorem pricesRange38 : Holds RankThreeCachedPrices.test 8214 8226 :=
  (SpaceCensus.CensusTable.join tile38_0 tile38_1)

end Levine.RankThreeLowCharts.Chart78
