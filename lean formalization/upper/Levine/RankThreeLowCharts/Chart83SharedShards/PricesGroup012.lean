import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart83
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile36_0 : Holds RankThreeCachedPrices.test 8919 8925 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8919 6 (by kernel_check_true)

private theorem tile36_1 : Holds RankThreeCachedPrices.test 8925 8931 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8925 6 (by kernel_check_true)

theorem pricesRange36 : Holds RankThreeCachedPrices.test 8919 8931 :=
  (SpaceCensus.CensusTable.join tile36_0 tile36_1)

private theorem tile37_0 : Holds RankThreeCachedPrices.test 8931 8937 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8931 6 (by kernel_check_true)

private theorem tile37_1 : Holds RankThreeCachedPrices.test 8937 8943 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8937 6 (by kernel_check_true)

theorem pricesRange37 : Holds RankThreeCachedPrices.test 8931 8943 :=
  (SpaceCensus.CensusTable.join tile37_0 tile37_1)

private theorem tile38_0 : Holds RankThreeCachedPrices.test 8943 8949 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8943 6 (by kernel_check_true)

private theorem tile38_1 : Holds RankThreeCachedPrices.test 8949 8955 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8949 6 (by kernel_check_true)

theorem pricesRange38 : Holds RankThreeCachedPrices.test 8943 8955 :=
  (SpaceCensus.CensusTable.join tile38_0 tile38_1)

end Levine.RankThreeLowCharts.Chart83
