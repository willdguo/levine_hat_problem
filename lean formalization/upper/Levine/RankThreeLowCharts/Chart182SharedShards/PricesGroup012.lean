import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile36_0 : Holds RankThreeCachedPrices.test 14602 14608 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14602 6 (by kernel_check_true)

private theorem tile36_1 : Holds RankThreeCachedPrices.test 14608 14614 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14608 6 (by kernel_check_true)

theorem pricesRange36 : Holds RankThreeCachedPrices.test 14602 14614 :=
  (SpaceCensus.CensusTable.join tile36_0 tile36_1)

private theorem tile37_0 : Holds RankThreeCachedPrices.test 14614 14620 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14614 6 (by kernel_check_true)

private theorem tile37_1 : Holds RankThreeCachedPrices.test 14620 14626 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14620 6 (by kernel_check_true)

theorem pricesRange37 : Holds RankThreeCachedPrices.test 14614 14626 :=
  (SpaceCensus.CensusTable.join tile37_0 tile37_1)

private theorem tile38_0 : Holds RankThreeCachedPrices.test 14626 14632 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14626 6 (by kernel_check_true)

private theorem tile38_1 : Holds RankThreeCachedPrices.test 14632 14638 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14632 6 (by kernel_check_true)

theorem pricesRange38 : Holds RankThreeCachedPrices.test 14626 14638 :=
  (SpaceCensus.CensusTable.join tile38_0 tile38_1)

end Levine.RankThreeLowCharts.Chart182
