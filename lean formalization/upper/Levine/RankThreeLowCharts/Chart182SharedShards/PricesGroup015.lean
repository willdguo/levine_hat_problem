import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile45_0 : Holds RankThreeCachedPrices.test 14710 14716 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14710 6 (by kernel_check_true)

private theorem tile45_1 : Holds RankThreeCachedPrices.test 14716 14722 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14716 6 (by kernel_check_true)

theorem pricesRange45 : Holds RankThreeCachedPrices.test 14710 14722 :=
  (SpaceCensus.CensusTable.join tile45_0 tile45_1)

private theorem tile46_0 : Holds RankThreeCachedPrices.test 14722 14728 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14722 6 (by kernel_check_true)

private theorem tile46_1 : Holds RankThreeCachedPrices.test 14728 14734 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14728 6 (by kernel_check_true)

theorem pricesRange46 : Holds RankThreeCachedPrices.test 14722 14734 :=
  (SpaceCensus.CensusTable.join tile46_0 tile46_1)

private theorem tile47_0 : Holds RankThreeCachedPrices.test 14734 14740 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14734 6 (by kernel_check_true)

private theorem tile47_1 : Holds RankThreeCachedPrices.test 14740 14746 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14740 6 (by kernel_check_true)

theorem pricesRange47 : Holds RankThreeCachedPrices.test 14734 14746 :=
  (SpaceCensus.CensusTable.join tile47_0 tile47_1)

end Levine.RankThreeLowCharts.Chart182
