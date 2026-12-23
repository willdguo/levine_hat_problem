import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart706
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 37941 37947 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37941 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 37947 37953 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37947 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 37941 37953 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 37953 37959 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37953 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 37959 37965 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37959 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 37953 37965 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 37965 37971 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37965 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 37971 37977 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37971 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 37965 37977 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart706
