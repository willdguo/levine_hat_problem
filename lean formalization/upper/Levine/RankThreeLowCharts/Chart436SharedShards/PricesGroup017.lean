import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile51_0 : Holds RankThreeCachedPrices.test 25653 25659 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25653 6 (by kernel_check_true)

private theorem tile51_1 : Holds RankThreeCachedPrices.test 25659 25665 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25659 6 (by kernel_check_true)

theorem pricesRange51 : Holds RankThreeCachedPrices.test 25653 25665 :=
  (SpaceCensus.CensusTable.join tile51_0 tile51_1)

private theorem tile52_0 : Holds RankThreeCachedPrices.test 25665 25671 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25665 6 (by kernel_check_true)

private theorem tile52_1 : Holds RankThreeCachedPrices.test 25671 25677 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25671 6 (by kernel_check_true)

theorem pricesRange52 : Holds RankThreeCachedPrices.test 25665 25677 :=
  (SpaceCensus.CensusTable.join tile52_0 tile52_1)

private theorem tile53_0 : Holds RankThreeCachedPrices.test 25677 25683 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25677 6 (by kernel_check_true)

private theorem tile53_1 : Holds RankThreeCachedPrices.test 25683 25689 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25683 6 (by kernel_check_true)

theorem pricesRange53 : Holds RankThreeCachedPrices.test 25677 25689 :=
  (SpaceCensus.CensusTable.join tile53_0 tile53_1)

end Levine.RankThreeLowCharts.Chart436
