import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart706
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 37761 37767 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37761 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 37767 37773 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37767 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 37761 37773 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 37773 37779 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37773 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 37779 37785 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37779 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 37773 37785 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 37785 37791 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37785 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 37791 37797 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37791 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 37785 37797 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart706
