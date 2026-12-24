import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile45_0 : Holds RankThreeCachedPrices.test 26248 26254 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26248 6 (by kernel_check_true)

private theorem tile45_1 : Holds RankThreeCachedPrices.test 26254 26260 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26254 6 (by kernel_check_true)

theorem pricesRange45 : Holds RankThreeCachedPrices.test 26248 26260 :=
  (SpaceCensus.CensusTable.join tile45_0 tile45_1)

private theorem tile46_0 : Holds RankThreeCachedPrices.test 26260 26266 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26260 6 (by kernel_check_true)

private theorem tile46_1 : Holds RankThreeCachedPrices.test 26266 26272 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26266 6 (by kernel_check_true)

theorem pricesRange46 : Holds RankThreeCachedPrices.test 26260 26272 :=
  (SpaceCensus.CensusTable.join tile46_0 tile46_1)

private theorem tile47_0 : Holds RankThreeCachedPrices.test 26272 26278 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26272 6 (by kernel_check_true)

private theorem tile47_1 : Holds RankThreeCachedPrices.test 26278 26284 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26278 6 (by kernel_check_true)

theorem pricesRange47 : Holds RankThreeCachedPrices.test 26272 26284 :=
  (SpaceCensus.CensusTable.join tile47_0 tile47_1)

end Levine.RankThreeLowCharts.Chart437
