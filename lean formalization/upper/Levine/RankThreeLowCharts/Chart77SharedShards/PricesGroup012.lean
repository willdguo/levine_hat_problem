import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile36_0 : Holds RankThreeCachedPrices.test 7614 7620 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7614 6 (by kernel_check_true)

private theorem tile36_1 : Holds RankThreeCachedPrices.test 7620 7626 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7620 6 (by kernel_check_true)

theorem pricesRange36 : Holds RankThreeCachedPrices.test 7614 7626 :=
  (SpaceCensus.CensusTable.join tile36_0 tile36_1)

private theorem tile37_0 : Holds RankThreeCachedPrices.test 7626 7632 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7626 6 (by kernel_check_true)

private theorem tile37_1 : Holds RankThreeCachedPrices.test 7632 7638 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7632 6 (by kernel_check_true)

theorem pricesRange37 : Holds RankThreeCachedPrices.test 7626 7638 :=
  (SpaceCensus.CensusTable.join tile37_0 tile37_1)

private theorem tile38_0 : Holds RankThreeCachedPrices.test 7638 7644 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7638 6 (by kernel_check_true)

private theorem tile38_1 : Holds RankThreeCachedPrices.test 7644 7650 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7644 6 (by kernel_check_true)

theorem pricesRange38 : Holds RankThreeCachedPrices.test 7638 7650 :=
  (SpaceCensus.CensusTable.join tile38_0 tile38_1)

end Levine.RankThreeLowCharts.Chart77
