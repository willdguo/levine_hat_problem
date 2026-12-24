import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 7974 7980 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7974 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 7980 7986 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7980 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 7974 7986 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 7986 7992 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7986 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 7992 7998 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7992 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 7986 7998 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 7998 8004 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7998 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 8004 8010 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8004 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 7998 8010 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart78
