import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart313
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 20857 20863 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20857 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 20863 20869 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20863 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 20857 20869 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 20869 20875 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20869 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 20875 20881 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20875 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 20869 20881 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 20881 20887 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20881 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 20887 20893 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20887 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 20881 20893 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart313
