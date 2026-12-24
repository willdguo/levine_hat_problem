import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart88
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 9700 9706 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9700 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 9706 9712 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9706 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 9700 9712 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 9712 9718 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9712 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 9718 9724 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9718 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 9712 9724 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 9724 9730 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9724 6 (by kernel_check_true)

private theorem tile32_1 : Holds RankThreeCachedPrices.test 9730 9736 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9730 6 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 9724 9736 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart88
