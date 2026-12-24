import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 25401 25407 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25401 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 25407 25413 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25407 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 25401 25413 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 25413 25419 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25413 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 25419 25425 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25419 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 25413 25425 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 25425 25431 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25425 6 (by kernel_check_true)

private theorem tile32_1 : Holds RankThreeCachedPrices.test 25431 25437 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25431 6 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 25425 25437 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart436
