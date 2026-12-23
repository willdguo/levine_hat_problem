import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart571
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 33917 33923 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33917 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 33923 33929 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33923 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 33917 33929 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 33929 33935 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33929 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 33935 33941 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33935 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 33929 33941 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 33941 33947 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33941 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 33947 33953 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33947 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 33941 33953 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart571
