import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart56
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 5662 5668 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5662 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 5668 5674 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5668 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 5662 5674 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 5674 5680 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5674 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 5680 5686 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5680 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 5674 5686 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 5686 5692 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5686 6 (by kernel_check_true)

private theorem tile32_1 : Holds RankThreeCachedPrices.test 5692 5698 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5692 6 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 5686 5698 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart56
