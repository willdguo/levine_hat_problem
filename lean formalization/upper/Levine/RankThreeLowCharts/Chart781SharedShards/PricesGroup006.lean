import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart781
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 40619 40625 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40619 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 40625 40631 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40625 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 40619 40631 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 40631 40637 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40631 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 40637 40643 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40637 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 40631 40643 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 40643 40649 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40643 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 40649 40655 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40649 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 40643 40655 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart781
