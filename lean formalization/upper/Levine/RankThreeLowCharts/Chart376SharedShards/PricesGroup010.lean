import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart376
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 23053 23059 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23053 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 23059 23065 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23059 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 23053 23065 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 23065 23071 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23065 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 23071 23077 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23071 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 23065 23077 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 23077 23083 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23077 6 (by kernel_check_true)

private theorem tile32_1 : Holds RankThreeCachedPrices.test 23083 23089 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23083 6 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 23077 23089 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart376
