import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 25924 25930 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25924 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 25930 25936 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25930 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 25924 25936 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 25936 25942 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25936 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 25942 25948 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25942 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 25936 25948 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 25948 25954 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25948 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 25954 25960 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25954 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 25948 25960 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart437
