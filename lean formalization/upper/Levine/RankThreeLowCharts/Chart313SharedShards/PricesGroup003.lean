import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart313
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 20713 20719 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20713 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 20719 20725 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20719 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 20713 20725 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 20725 20731 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20725 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 20731 20737 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20731 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 20725 20737 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 20737 20743 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20737 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 20743 20749 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20743 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 20737 20749 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart313
