import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart735
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 39039 39045 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39039 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 39045 39051 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39045 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 39039 39051 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 39051 39057 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39051 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 39057 39063 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39057 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 39051 39063 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 39063 39069 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39063 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 39069 39075 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39069 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 39063 39075 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart735
