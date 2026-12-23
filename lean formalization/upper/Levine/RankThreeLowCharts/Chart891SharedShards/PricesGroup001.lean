import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart891
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 42754 42760 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42754 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 42760 42766 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42760 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 42754 42766 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 42766 42772 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42766 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 42772 42778 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42772 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 42766 42778 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 42778 42784 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42778 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 42784 42790 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42784 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 42778 42790 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart891
