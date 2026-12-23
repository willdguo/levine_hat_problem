import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart891
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 42970 42976 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42970 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 42976 42982 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42976 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 42970 42982 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 42982 42988 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42982 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 42988 42994 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42988 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 42982 42994 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 42994 43000 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42994 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 43000 43006 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 43000 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 42994 43006 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart891
