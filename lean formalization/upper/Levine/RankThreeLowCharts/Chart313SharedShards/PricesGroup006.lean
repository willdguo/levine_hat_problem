import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart313
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 20821 20827 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20821 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 20827 20833 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20827 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 20821 20833 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 20833 20839 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20833 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 20839 20845 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20839 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 20833 20845 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 20845 20851 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20845 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 20851 20857 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20851 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 20845 20857 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart313
