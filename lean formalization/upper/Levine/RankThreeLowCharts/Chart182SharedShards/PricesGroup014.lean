import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile42_0 : Holds RankThreeCachedPrices.test 14674 14680 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14674 6 (by kernel_check_true)

private theorem tile42_1 : Holds RankThreeCachedPrices.test 14680 14686 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14680 6 (by kernel_check_true)

theorem pricesRange42 : Holds RankThreeCachedPrices.test 14674 14686 :=
  (SpaceCensus.CensusTable.join tile42_0 tile42_1)

private theorem tile43_0 : Holds RankThreeCachedPrices.test 14686 14692 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14686 6 (by kernel_check_true)

private theorem tile43_1 : Holds RankThreeCachedPrices.test 14692 14698 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14692 6 (by kernel_check_true)

theorem pricesRange43 : Holds RankThreeCachedPrices.test 14686 14698 :=
  (SpaceCensus.CensusTable.join tile43_0 tile43_1)

private theorem tile44_0 : Holds RankThreeCachedPrices.test 14698 14704 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14698 6 (by kernel_check_true)

private theorem tile44_1 : Holds RankThreeCachedPrices.test 14704 14710 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14704 6 (by kernel_check_true)

theorem pricesRange44 : Holds RankThreeCachedPrices.test 14698 14710 :=
  (SpaceCensus.CensusTable.join tile44_0 tile44_1)

end Levine.RankThreeLowCharts.Chart182
