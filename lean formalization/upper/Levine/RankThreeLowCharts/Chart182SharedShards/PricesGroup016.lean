import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile48_0 : Holds RankThreeCachedPrices.test 14746 14752 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14746 6 (by kernel_check_true)

private theorem tile48_1 : Holds RankThreeCachedPrices.test 14752 14758 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14752 6 (by kernel_check_true)

theorem pricesRange48 : Holds RankThreeCachedPrices.test 14746 14758 :=
  (SpaceCensus.CensusTable.join tile48_0 tile48_1)

private theorem tile49_0 : Holds RankThreeCachedPrices.test 14758 14764 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14758 6 (by kernel_check_true)

private theorem tile49_1 : Holds RankThreeCachedPrices.test 14764 14770 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14764 6 (by kernel_check_true)

theorem pricesRange49 : Holds RankThreeCachedPrices.test 14758 14770 :=
  (SpaceCensus.CensusTable.join tile49_0 tile49_1)

private theorem tile50_0 : Holds RankThreeCachedPrices.test 14770 14776 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14770 6 (by kernel_check_true)

private theorem tile50_1 : Holds RankThreeCachedPrices.test 14776 14782 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14776 6 (by kernel_check_true)

theorem pricesRange50 : Holds RankThreeCachedPrices.test 14770 14782 :=
  (SpaceCensus.CensusTable.join tile50_0 tile50_1)

end Levine.RankThreeLowCharts.Chart182
