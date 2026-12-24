import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart5
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 924 930 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 924 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 930 936 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 930 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 924 936 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 936 942 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 936 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 942 948 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 942 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 936 948 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 948 954 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 948 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 954 960 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 954 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 948 960 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart5
