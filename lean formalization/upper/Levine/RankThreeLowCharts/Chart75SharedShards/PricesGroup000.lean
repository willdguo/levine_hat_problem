import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart75
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 6832 6838 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6832 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 6838 6844 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6838 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 6832 6844 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 6844 6850 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6844 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 6850 6856 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6850 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 6844 6856 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 6856 6862 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6856 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 6862 6868 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6862 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 6856 6868 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart75
