import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart376
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 22909 22915 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22909 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 22915 22921 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22915 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 22909 22921 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 22921 22927 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22921 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 22927 22933 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22927 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 22921 22933 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 22933 22939 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22933 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 22939 22945 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22939 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 22933 22945 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart376
