import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 25077 25083 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25077 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 25083 25089 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25083 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 25077 25089 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 25089 25095 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25089 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 25095 25101 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25095 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 25089 25101 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 25101 25107 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25101 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 25107 25113 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25107 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 25101 25113 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart436
