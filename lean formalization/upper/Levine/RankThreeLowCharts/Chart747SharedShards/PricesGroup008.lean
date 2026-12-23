import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart747
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 40009 40015 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40009 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 40015 40021 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40015 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 40009 40021 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 40021 40027 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40021 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 40027 40033 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40027 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 40021 40033 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 40033 40039 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40033 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 40039 40045 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40039 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 40033 40045 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart747
