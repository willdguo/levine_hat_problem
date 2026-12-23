import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart90
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 9926 9932 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9926 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 9932 9938 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9932 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 9926 9938 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 9938 9944 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9938 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 9944 9950 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9944 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 9938 9950 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 9950 9956 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9950 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 9956 9962 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9956 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 9950 9962 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart90
