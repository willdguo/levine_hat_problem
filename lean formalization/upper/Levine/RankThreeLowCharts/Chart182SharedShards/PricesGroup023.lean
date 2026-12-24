import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile69_0 : Holds RankThreeCachedPrices.test 14998 15004 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14998 6 (by kernel_check_true)

private theorem tile69_1 : Holds RankThreeCachedPrices.test 15004 15010 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15004 6 (by kernel_check_true)

theorem pricesRange69 : Holds RankThreeCachedPrices.test 14998 15010 :=
  (SpaceCensus.CensusTable.join tile69_0 tile69_1)

private theorem tile70_0 : Holds RankThreeCachedPrices.test 15010 15016 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15010 6 (by kernel_check_true)

private theorem tile70_1 : Holds RankThreeCachedPrices.test 15016 15022 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15016 6 (by kernel_check_true)

theorem pricesRange70 : Holds RankThreeCachedPrices.test 15010 15022 :=
  (SpaceCensus.CensusTable.join tile70_0 tile70_1)

private theorem tile71_0 : Holds RankThreeCachedPrices.test 15022 15028 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15022 6 (by kernel_check_true)

private theorem tile71_1 : Holds RankThreeCachedPrices.test 15028 15034 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15028 6 (by kernel_check_true)

theorem pricesRange71 : Holds RankThreeCachedPrices.test 15022 15034 :=
  (SpaceCensus.CensusTable.join tile71_0 tile71_1)

end Levine.RankThreeLowCharts.Chart182
