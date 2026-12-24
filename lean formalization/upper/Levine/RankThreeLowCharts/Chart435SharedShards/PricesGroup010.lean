import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart435
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 24941 24947 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24941 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 24947 24953 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24947 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 24941 24953 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 24953 24959 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24953 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 24959 24965 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24959 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 24953 24965 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 24965 24971 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24965 6 (by kernel_check_true)

private theorem tile32_1 : Holds RankThreeCachedPrices.test 24971 24977 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24971 6 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 24965 24977 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart435
