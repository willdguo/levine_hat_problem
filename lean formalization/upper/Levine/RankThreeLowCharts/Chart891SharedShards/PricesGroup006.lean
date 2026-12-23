import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart891
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 42934 42940 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42934 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 42940 42946 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42940 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 42934 42946 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 42946 42952 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42946 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 42952 42958 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42952 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 42946 42958 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 42958 42964 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42958 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 42964 42970 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42964 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 42958 42970 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart891
