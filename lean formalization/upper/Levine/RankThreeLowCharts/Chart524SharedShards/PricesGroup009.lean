import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart524
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 32275 32281 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32275 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 32281 32287 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32281 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 32275 32287 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 32287 32288 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32287 1 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 32287 32288 :=
  tile28_0

end Levine.RankThreeLowCharts.Chart524
