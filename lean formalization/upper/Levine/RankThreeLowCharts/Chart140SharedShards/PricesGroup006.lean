import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart140
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 12236 12242 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12236 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 12242 12248 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12242 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 12236 12248 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 12248 12254 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12248 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 12254 12260 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12254 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 12248 12260 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 12260 12266 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12260 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 12266 12272 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12266 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 12260 12272 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart140
