import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart706
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 37977 37983 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37977 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 37983 37989 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37983 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 37977 37989 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 37989 37995 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37989 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 37995 38001 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37995 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 37989 38001 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 38001 38007 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38001 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 38007 38013 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38007 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 38001 38013 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart706
