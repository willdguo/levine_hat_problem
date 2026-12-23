import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart631
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 35918 35924 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35918 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 35924 35930 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35924 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 35918 35930 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 35930 35935 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35930 5 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 35930 35935 :=
  tile25_0

end Levine.RankThreeLowCharts.Chart631
