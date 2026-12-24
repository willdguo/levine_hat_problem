import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart465
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 27993 27999 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27993 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 27999 28005 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27999 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 27993 28005 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 28005 28011 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28005 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 28011 28017 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28011 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 28005 28017 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 28017 28023 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28017 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 28023 28029 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28023 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 28017 28029 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart465
