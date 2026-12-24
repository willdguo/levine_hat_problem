import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart435
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 24905 24911 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24905 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 24911 24917 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24911 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 24905 24917 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 24917 24923 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24917 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 24923 24929 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24923 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 24917 24929 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 24929 24935 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24929 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 24935 24941 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24935 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 24929 24941 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart435
