import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile36_0 : Holds RankThreeCachedPrices.test 26140 26146 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26140 6 (by kernel_check_true)

private theorem tile36_1 : Holds RankThreeCachedPrices.test 26146 26152 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26146 6 (by kernel_check_true)

theorem pricesRange36 : Holds RankThreeCachedPrices.test 26140 26152 :=
  (SpaceCensus.CensusTable.join tile36_0 tile36_1)

private theorem tile37_0 : Holds RankThreeCachedPrices.test 26152 26158 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26152 6 (by kernel_check_true)

private theorem tile37_1 : Holds RankThreeCachedPrices.test 26158 26164 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26158 6 (by kernel_check_true)

theorem pricesRange37 : Holds RankThreeCachedPrices.test 26152 26164 :=
  (SpaceCensus.CensusTable.join tile37_0 tile37_1)

private theorem tile38_0 : Holds RankThreeCachedPrices.test 26164 26170 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26164 6 (by kernel_check_true)

private theorem tile38_1 : Holds RankThreeCachedPrices.test 26170 26176 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26170 6 (by kernel_check_true)

theorem pricesRange38 : Holds RankThreeCachedPrices.test 26164 26176 :=
  (SpaceCensus.CensusTable.join tile38_0 tile38_1)

end Levine.RankThreeLowCharts.Chart437
