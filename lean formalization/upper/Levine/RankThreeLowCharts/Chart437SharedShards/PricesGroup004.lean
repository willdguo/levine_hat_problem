import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 25852 25858 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25852 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 25858 25864 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25858 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 25852 25864 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 25864 25870 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25864 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 25870 25876 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25870 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 25864 25876 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 25876 25882 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25876 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 25882 25888 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25882 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 25876 25888 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart437
