import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart88
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 9556 9562 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9556 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 9562 9568 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9562 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 9556 9568 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 9568 9574 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9568 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 9574 9580 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9574 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 9568 9580 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 9580 9586 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9580 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 9586 9592 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9586 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 9580 9592 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart88
