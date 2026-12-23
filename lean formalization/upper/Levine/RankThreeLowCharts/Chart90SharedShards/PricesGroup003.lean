import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart90
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 9998 10004 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9998 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 10004 10010 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10004 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 9998 10010 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 10010 10016 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10010 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 10016 10022 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10016 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 10010 10022 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 10022 10028 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10022 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 10028 10034 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10028 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 10022 10034 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart90
