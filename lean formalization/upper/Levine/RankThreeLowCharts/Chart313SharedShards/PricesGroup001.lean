import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart313
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 20641 20647 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20641 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 20647 20653 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20647 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 20641 20653 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 20653 20659 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20653 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 20659 20665 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20659 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 20653 20665 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 20665 20671 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20665 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 20671 20677 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20671 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 20665 20677 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart313
