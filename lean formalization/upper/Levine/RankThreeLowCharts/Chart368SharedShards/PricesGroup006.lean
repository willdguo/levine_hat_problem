import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart368
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 21472 21478 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21472 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 21478 21484 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21478 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 21472 21484 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 21484 21490 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21484 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 21490 21496 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21490 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 21484 21496 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 21496 21502 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21496 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 21502 21508 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21502 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 21496 21508 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart368
