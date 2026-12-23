import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart57
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 5980 5986 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5980 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 5986 5992 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5986 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 5980 5992 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 5992 5998 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5992 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 5998 6004 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5998 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 5992 6004 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 6004 6010 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6004 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 6010 6016 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6010 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 6004 6016 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart57
