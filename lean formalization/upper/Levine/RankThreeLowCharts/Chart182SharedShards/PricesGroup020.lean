import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile60_0 : Holds RankThreeCachedPrices.test 14890 14896 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14890 6 (by kernel_check_true)

private theorem tile60_1 : Holds RankThreeCachedPrices.test 14896 14902 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14896 6 (by kernel_check_true)

theorem pricesRange60 : Holds RankThreeCachedPrices.test 14890 14902 :=
  (SpaceCensus.CensusTable.join tile60_0 tile60_1)

private theorem tile61_0 : Holds RankThreeCachedPrices.test 14902 14908 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14902 6 (by kernel_check_true)

private theorem tile61_1 : Holds RankThreeCachedPrices.test 14908 14914 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14908 6 (by kernel_check_true)

theorem pricesRange61 : Holds RankThreeCachedPrices.test 14902 14914 :=
  (SpaceCensus.CensusTable.join tile61_0 tile61_1)

private theorem tile62_0 : Holds RankThreeCachedPrices.test 14914 14920 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14914 6 (by kernel_check_true)

private theorem tile62_1 : Holds RankThreeCachedPrices.test 14920 14926 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14920 6 (by kernel_check_true)

theorem pricesRange62 : Holds RankThreeCachedPrices.test 14914 14926 :=
  (SpaceCensus.CensusTable.join tile62_0 tile62_1)

end Levine.RankThreeLowCharts.Chart182
