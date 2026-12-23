import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart174
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 14000 14006 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14000 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 14006 14012 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14006 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 14000 14012 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 14012 14018 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14012 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 14018 14024 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14018 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 14012 14024 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 14024 14030 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14024 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 14030 14035 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14030 5 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 14024 14035 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart174
