import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 25888 25894 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25888 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 25894 25900 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25894 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 25888 25900 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 25900 25906 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25900 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 25906 25912 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25906 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 25900 25912 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 25912 25918 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25912 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 25918 25924 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25918 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 25912 25924 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart437
