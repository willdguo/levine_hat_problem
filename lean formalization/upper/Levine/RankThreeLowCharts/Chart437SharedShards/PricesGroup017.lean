import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile51_0 : Holds RankThreeCachedPrices.test 26320 26326 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26320 6 (by kernel_check_true)

private theorem tile51_1 : Holds RankThreeCachedPrices.test 26326 26332 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26326 6 (by kernel_check_true)

theorem pricesRange51 : Holds RankThreeCachedPrices.test 26320 26332 :=
  (SpaceCensus.CensusTable.join tile51_0 tile51_1)

private theorem tile52_0 : Holds RankThreeCachedPrices.test 26332 26338 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26332 6 (by kernel_check_true)

private theorem tile52_1 : Holds RankThreeCachedPrices.test 26338 26341 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26338 3 (by kernel_check_true)

theorem pricesRange52 : Holds RankThreeCachedPrices.test 26332 26341 :=
  (SpaceCensus.CensusTable.join tile52_0 tile52_1)

end Levine.RankThreeLowCharts.Chart437
