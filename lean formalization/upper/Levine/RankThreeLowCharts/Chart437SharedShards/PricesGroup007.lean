import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 25960 25966 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25960 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 25966 25972 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25966 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 25960 25972 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 25972 25978 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25972 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 25978 25984 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25978 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 25972 25984 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 25984 25990 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25984 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 25990 25996 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25990 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 25984 25996 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart437
