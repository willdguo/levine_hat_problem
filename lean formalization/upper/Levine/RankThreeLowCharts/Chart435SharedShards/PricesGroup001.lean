import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart435
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 24617 24623 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24617 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 24623 24629 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24623 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 24617 24629 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 24629 24635 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24629 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 24635 24641 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24635 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 24629 24641 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 24641 24647 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24641 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 24647 24653 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24647 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 24641 24653 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart435
