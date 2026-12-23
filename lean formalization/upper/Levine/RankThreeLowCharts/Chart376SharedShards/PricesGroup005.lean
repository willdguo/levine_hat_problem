import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart376
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 22873 22879 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22873 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 22879 22885 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22879 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 22873 22885 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 22885 22891 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22885 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 22891 22897 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22891 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 22885 22897 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 22897 22903 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22897 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 22903 22909 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22903 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 22897 22909 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart376
