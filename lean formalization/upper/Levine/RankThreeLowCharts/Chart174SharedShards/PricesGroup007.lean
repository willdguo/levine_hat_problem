import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart174
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 13928 13934 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13928 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 13934 13940 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13934 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 13928 13940 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 13940 13946 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13940 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 13946 13952 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13946 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 13940 13952 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 13952 13958 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13952 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 13958 13964 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13958 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 13952 13964 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart174
