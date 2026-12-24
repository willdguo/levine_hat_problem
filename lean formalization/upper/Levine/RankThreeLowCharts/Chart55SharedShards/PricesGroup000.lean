import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart55
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 4930 4936 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4930 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 4936 4942 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4936 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 4930 4942 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 4942 4948 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4942 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 4948 4954 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4948 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 4942 4954 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 4954 4960 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4954 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 4960 4966 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4960 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 4954 4966 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart55
