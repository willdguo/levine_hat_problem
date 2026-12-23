import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart368
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 21616 21622 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21616 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 21622 21628 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21622 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 21616 21628 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 21628 21634 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21628 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 21634 21640 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21634 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 21628 21640 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 21640 21646 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21640 6 (by kernel_check_true)

private theorem tile32_1 : Holds RankThreeCachedPrices.test 21646 21652 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21646 6 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 21640 21652 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart368
