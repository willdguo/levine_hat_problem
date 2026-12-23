import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart53
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 4406 4412 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4406 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 4412 4418 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4412 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 4406 4418 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 4418 4424 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4418 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 4424 4430 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4424 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 4418 4430 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 4430 4436 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4430 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 4436 4442 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4436 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 4430 4442 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart53
