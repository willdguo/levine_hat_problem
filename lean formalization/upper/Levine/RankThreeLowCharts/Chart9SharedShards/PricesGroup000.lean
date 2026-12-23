import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart9
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 1636 1642 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1636 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 1642 1648 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1642 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 1636 1648 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 1648 1654 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1648 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 1654 1660 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1654 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 1648 1660 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 1660 1666 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1660 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 1666 1672 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1666 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 1660 1672 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart9
