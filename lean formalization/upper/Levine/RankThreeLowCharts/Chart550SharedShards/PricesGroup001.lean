import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart550
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 32507 32513 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32507 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 32513 32519 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32513 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 32507 32519 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 32519 32525 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32519 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 32525 32531 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32525 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 32519 32531 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 32531 32537 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32531 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 32537 32543 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32537 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 32531 32543 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart550
