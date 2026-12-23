import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart571
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 33953 33959 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33953 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 33959 33965 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33959 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 33953 33965 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 33965 33971 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33965 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 33971 33977 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33971 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 33965 33977 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 33977 33983 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33977 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 33983 33989 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33983 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 33977 33989 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart571
