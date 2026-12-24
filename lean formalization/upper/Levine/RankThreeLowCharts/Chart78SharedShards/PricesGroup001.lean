import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 7794 7800 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7794 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 7800 7806 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7800 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 7794 7806 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 7806 7812 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7806 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 7812 7818 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7812 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 7806 7818 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 7818 7824 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7818 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 7824 7830 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7824 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 7818 7830 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart78
