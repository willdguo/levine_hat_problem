import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart54
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 4585 4591 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4585 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 4591 4597 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4591 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 4585 4597 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 4597 4603 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4597 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 4603 4609 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4603 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 4597 4609 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 4609 4615 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4609 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 4615 4621 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4615 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 4609 4621 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart54
