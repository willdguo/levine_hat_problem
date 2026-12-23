import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart781
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 40763 40769 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40763 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 40769 40775 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40769 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 40763 40775 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 40775 40781 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40775 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 40781 40787 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40781 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 40775 40787 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 40787 40793 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40787 6 (by kernel_check_true)

private theorem tile32_1 : Holds RankThreeCachedPrices.test 40793 40799 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40793 6 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 40787 40799 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart781
