import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 7758 7764 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7758 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 7764 7770 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7764 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 7758 7770 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 7770 7776 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7770 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 7776 7782 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7776 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 7770 7782 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 7782 7788 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7782 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 7788 7794 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7788 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 7782 7794 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart78
