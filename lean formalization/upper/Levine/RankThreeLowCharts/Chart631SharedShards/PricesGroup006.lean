import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart631
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 35846 35852 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35846 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 35852 35858 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35852 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 35846 35858 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 35858 35864 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35858 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 35864 35870 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35864 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 35858 35870 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 35870 35876 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35870 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 35876 35882 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35876 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 35870 35882 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart631
