import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart75
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 7048 7054 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7048 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 7054 7060 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7054 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 7048 7060 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 7060 7066 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7060 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 7066 7072 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7066 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 7060 7072 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 7072 7078 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7072 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 7078 7084 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7078 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 7072 7084 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart75
