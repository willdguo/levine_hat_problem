import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 25744 25750 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25744 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 25750 25756 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25750 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 25744 25756 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 25756 25762 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25756 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 25762 25768 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25762 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 25756 25768 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 25768 25774 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25768 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 25774 25780 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25774 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 25768 25780 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart437
