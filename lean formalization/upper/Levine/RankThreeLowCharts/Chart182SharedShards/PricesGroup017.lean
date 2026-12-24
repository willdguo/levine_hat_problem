import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile51_0 : Holds RankThreeCachedPrices.test 14782 14788 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14782 6 (by kernel_check_true)

private theorem tile51_1 : Holds RankThreeCachedPrices.test 14788 14794 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14788 6 (by kernel_check_true)

theorem pricesRange51 : Holds RankThreeCachedPrices.test 14782 14794 :=
  (SpaceCensus.CensusTable.join tile51_0 tile51_1)

private theorem tile52_0 : Holds RankThreeCachedPrices.test 14794 14800 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14794 6 (by kernel_check_true)

private theorem tile52_1 : Holds RankThreeCachedPrices.test 14800 14806 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14800 6 (by kernel_check_true)

theorem pricesRange52 : Holds RankThreeCachedPrices.test 14794 14806 :=
  (SpaceCensus.CensusTable.join tile52_0 tile52_1)

private theorem tile53_0 : Holds RankThreeCachedPrices.test 14806 14812 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14806 6 (by kernel_check_true)

private theorem tile53_1 : Holds RankThreeCachedPrices.test 14812 14818 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14812 6 (by kernel_check_true)

theorem pricesRange53 : Holds RankThreeCachedPrices.test 14806 14818 :=
  (SpaceCensus.CensusTable.join tile53_0 tile53_1)

end Levine.RankThreeLowCharts.Chart182
