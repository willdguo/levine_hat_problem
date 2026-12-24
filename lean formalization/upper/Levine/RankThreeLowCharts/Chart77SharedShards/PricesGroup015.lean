import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile45_0 : Holds RankThreeCachedPrices.test 7722 7728 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7722 6 (by kernel_check_true)

private theorem tile45_1 : Holds RankThreeCachedPrices.test 7728 7734 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7728 6 (by kernel_check_true)

theorem pricesRange45 : Holds RankThreeCachedPrices.test 7722 7734 :=
  (SpaceCensus.CensusTable.join tile45_0 tile45_1)

private theorem tile46_0 : Holds RankThreeCachedPrices.test 7734 7740 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7734 6 (by kernel_check_true)

private theorem tile46_1 : Holds RankThreeCachedPrices.test 7740 7746 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7740 6 (by kernel_check_true)

theorem pricesRange46 : Holds RankThreeCachedPrices.test 7734 7746 :=
  (SpaceCensus.CensusTable.join tile46_0 tile46_1)

private theorem tile47_0 : Holds RankThreeCachedPrices.test 7746 7752 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7746 6 (by kernel_check_true)

private theorem tile47_1 : Holds RankThreeCachedPrices.test 7752 7758 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7752 6 (by kernel_check_true)

theorem pricesRange47 : Holds RankThreeCachedPrices.test 7746 7758 :=
  (SpaceCensus.CensusTable.join tile47_0 tile47_1)

end Levine.RankThreeLowCharts.Chart77
