import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart550
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 32795 32801 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32795 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 32801 32807 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32801 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 32795 32807 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 32807 32813 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32807 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 32813 32819 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32813 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 32807 32819 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 32819 32825 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32819 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 32825 32831 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32825 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 32819 32831 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart550
