import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart75
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 7120 7126 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7120 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 7126 7132 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7126 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 7120 7132 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 7132 7138 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7132 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 7138 7144 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7138 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 7132 7144 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 7144 7150 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7144 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 7150 7156 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7150 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 7144 7156 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart75
