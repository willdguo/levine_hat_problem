import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart88
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile36_0 : Holds RankThreeCachedPrices.test 9772 9778 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9772 6 (by kernel_check_true)

private theorem tile36_1 : Holds RankThreeCachedPrices.test 9778 9784 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9778 6 (by kernel_check_true)

theorem pricesRange36 : Holds RankThreeCachedPrices.test 9772 9784 :=
  (SpaceCensus.CensusTable.join tile36_0 tile36_1)

private theorem tile37_0 : Holds RankThreeCachedPrices.test 9784 9790 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9784 6 (by kernel_check_true)

private theorem tile37_1 : Holds RankThreeCachedPrices.test 9790 9796 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9790 6 (by kernel_check_true)

theorem pricesRange37 : Holds RankThreeCachedPrices.test 9784 9796 :=
  (SpaceCensus.CensusTable.join tile37_0 tile37_1)

private theorem tile38_0 : Holds RankThreeCachedPrices.test 9796 9802 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9796 6 (by kernel_check_true)

private theorem tile38_1 : Holds RankThreeCachedPrices.test 9802 9806 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9802 4 (by kernel_check_true)

theorem pricesRange38 : Holds RankThreeCachedPrices.test 9796 9806 :=
  (SpaceCensus.CensusTable.join tile38_0 tile38_1)

end Levine.RankThreeLowCharts.Chart88
