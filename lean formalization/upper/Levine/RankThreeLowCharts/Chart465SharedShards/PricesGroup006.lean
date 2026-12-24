import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart465
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 27957 27963 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27957 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 27963 27969 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27963 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 27957 27969 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 27969 27975 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27969 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 27975 27981 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27975 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 27969 27981 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 27981 27987 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27981 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 27987 27993 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27987 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 27981 27993 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart465
