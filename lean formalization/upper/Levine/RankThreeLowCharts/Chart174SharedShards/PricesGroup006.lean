import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart174
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 13892 13898 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13892 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 13898 13904 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13898 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 13892 13904 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 13904 13910 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13904 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 13910 13916 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13910 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 13904 13916 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 13916 13922 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13916 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 13922 13928 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13922 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 13916 13928 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart174
