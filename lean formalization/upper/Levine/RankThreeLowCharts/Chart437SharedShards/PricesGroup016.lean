import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile48_0 : Holds RankThreeCachedPrices.test 26284 26290 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26284 6 (by kernel_check_true)

private theorem tile48_1 : Holds RankThreeCachedPrices.test 26290 26296 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26290 6 (by kernel_check_true)

theorem pricesRange48 : Holds RankThreeCachedPrices.test 26284 26296 :=
  (SpaceCensus.CensusTable.join tile48_0 tile48_1)

private theorem tile49_0 : Holds RankThreeCachedPrices.test 26296 26302 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26296 6 (by kernel_check_true)

private theorem tile49_1 : Holds RankThreeCachedPrices.test 26302 26308 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26302 6 (by kernel_check_true)

theorem pricesRange49 : Holds RankThreeCachedPrices.test 26296 26308 :=
  (SpaceCensus.CensusTable.join tile49_0 tile49_1)

private theorem tile50_0 : Holds RankThreeCachedPrices.test 26308 26314 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26308 6 (by kernel_check_true)

private theorem tile50_1 : Holds RankThreeCachedPrices.test 26314 26320 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26314 6 (by kernel_check_true)

theorem pricesRange50 : Holds RankThreeCachedPrices.test 26308 26320 :=
  (SpaceCensus.CensusTable.join tile50_0 tile50_1)

end Levine.RankThreeLowCharts.Chart437
