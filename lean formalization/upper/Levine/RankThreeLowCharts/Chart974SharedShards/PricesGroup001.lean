import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart974
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 44005 44011 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44005 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 44011 44017 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44011 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 44005 44017 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 44017 44023 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44017 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 44023 44029 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44023 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 44017 44029 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 44029 44035 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44029 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 44035 44041 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44035 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 44029 44041 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart974
