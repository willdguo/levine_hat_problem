import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart5
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 852 858 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 852 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 858 864 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 858 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 852 864 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 864 870 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 864 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 870 876 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 870 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 864 876 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 876 882 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 876 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 882 888 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 882 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 876 888 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart5
