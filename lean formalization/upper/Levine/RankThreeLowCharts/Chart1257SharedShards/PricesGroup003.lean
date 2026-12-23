import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1257
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 47624 47630 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47624 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 47630 47636 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47630 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 47624 47636 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 47636 47642 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47636 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 47642 47648 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47642 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 47636 47648 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 47648 47654 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47648 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 47654 47660 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47654 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 47648 47660 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart1257
