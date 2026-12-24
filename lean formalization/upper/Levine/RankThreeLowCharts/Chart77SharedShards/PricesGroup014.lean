import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile42_0 : Holds RankThreeCachedPrices.test 7686 7692 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7686 6 (by kernel_check_true)

private theorem tile42_1 : Holds RankThreeCachedPrices.test 7692 7698 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7692 6 (by kernel_check_true)

theorem pricesRange42 : Holds RankThreeCachedPrices.test 7686 7698 :=
  (SpaceCensus.CensusTable.join tile42_0 tile42_1)

private theorem tile43_0 : Holds RankThreeCachedPrices.test 7698 7704 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7698 6 (by kernel_check_true)

private theorem tile43_1 : Holds RankThreeCachedPrices.test 7704 7710 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7704 6 (by kernel_check_true)

theorem pricesRange43 : Holds RankThreeCachedPrices.test 7698 7710 :=
  (SpaceCensus.CensusTable.join tile43_0 tile43_1)

private theorem tile44_0 : Holds RankThreeCachedPrices.test 7710 7716 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7710 6 (by kernel_check_true)

private theorem tile44_1 : Holds RankThreeCachedPrices.test 7716 7722 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7716 6 (by kernel_check_true)

theorem pricesRange44 : Holds RankThreeCachedPrices.test 7710 7722 :=
  (SpaceCensus.CensusTable.join tile44_0 tile44_1)

end Levine.RankThreeLowCharts.Chart77
