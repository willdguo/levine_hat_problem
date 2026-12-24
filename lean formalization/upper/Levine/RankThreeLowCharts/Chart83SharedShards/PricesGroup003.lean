import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart83
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 8595 8601 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8595 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 8601 8607 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8601 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 8595 8607 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 8607 8613 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8607 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 8613 8619 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8613 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 8607 8619 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 8619 8625 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8619 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 8625 8631 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8625 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 8619 8631 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart83
