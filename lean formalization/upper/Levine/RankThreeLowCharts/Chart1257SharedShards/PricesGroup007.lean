import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1257
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 47768 47774 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47768 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 47774 47780 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47774 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 47768 47780 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 47780 47786 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47780 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 47786 47792 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47786 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 47780 47792 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 47792 47798 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47792 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 47798 47804 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47798 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 47792 47804 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart1257
