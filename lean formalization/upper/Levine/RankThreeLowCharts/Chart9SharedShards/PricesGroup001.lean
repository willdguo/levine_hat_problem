import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart9
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 1672 1678 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1672 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 1678 1684 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1678 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 1672 1684 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 1684 1690 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1684 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 1690 1696 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1690 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 1684 1696 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 1696 1702 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1696 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 1702 1708 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1702 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 1696 1708 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart9
