import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart83
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 8703 8709 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8703 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 8709 8715 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8709 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 8703 8715 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 8715 8721 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8715 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 8721 8727 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8721 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 8715 8727 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 8727 8733 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8727 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 8733 8739 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8733 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 8727 8739 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart83
