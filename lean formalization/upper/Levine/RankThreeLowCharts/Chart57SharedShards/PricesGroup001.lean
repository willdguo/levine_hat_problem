import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart57
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 5764 5770 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5764 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 5770 5776 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5770 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 5764 5776 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 5776 5782 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5776 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 5782 5788 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5782 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 5776 5788 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 5788 5794 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5788 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 5794 5800 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5794 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 5788 5800 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart57
