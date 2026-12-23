import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart706
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 37869 37875 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37869 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 37875 37881 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37875 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 37869 37881 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 37881 37887 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37881 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 37887 37893 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37887 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 37881 37893 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 37893 37899 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37893 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 37899 37905 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37899 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 37893 37905 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart706
