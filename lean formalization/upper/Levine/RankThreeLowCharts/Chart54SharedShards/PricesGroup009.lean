import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart54
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 4873 4879 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4873 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 4879 4885 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4879 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 4873 4885 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 4885 4891 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4885 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 4891 4897 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4891 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 4885 4897 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 4897 4903 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4897 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 4903 4909 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4903 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 4897 4909 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart54
