import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart54
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 4657 4663 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4657 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 4663 4669 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4663 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 4657 4669 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 4669 4675 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4669 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 4675 4681 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4675 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 4669 4681 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 4681 4687 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4681 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 4687 4693 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4687 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 4681 4693 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart54
