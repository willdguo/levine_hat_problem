import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart435
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 24797 24803 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24797 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 24803 24809 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24803 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 24797 24809 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 24809 24815 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24809 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 24815 24821 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24815 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 24809 24821 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 24821 24827 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24821 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 24827 24833 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24827 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 24821 24833 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart435
