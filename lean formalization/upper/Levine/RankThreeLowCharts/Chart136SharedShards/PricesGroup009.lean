import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart136
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 11855 11861 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11855 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 11861 11867 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11861 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 11855 11867 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 11867 11873 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11867 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 11873 11879 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11873 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 11867 11879 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 11879 11885 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11879 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 11885 11891 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11885 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 11879 11891 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart136
