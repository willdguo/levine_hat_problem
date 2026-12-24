import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile48_0 : Holds RankThreeCachedPrices.test 25617 25623 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25617 6 (by kernel_check_true)

private theorem tile48_1 : Holds RankThreeCachedPrices.test 25623 25629 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25623 6 (by kernel_check_true)

theorem pricesRange48 : Holds RankThreeCachedPrices.test 25617 25629 :=
  (SpaceCensus.CensusTable.join tile48_0 tile48_1)

private theorem tile49_0 : Holds RankThreeCachedPrices.test 25629 25635 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25629 6 (by kernel_check_true)

private theorem tile49_1 : Holds RankThreeCachedPrices.test 25635 25641 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25635 6 (by kernel_check_true)

theorem pricesRange49 : Holds RankThreeCachedPrices.test 25629 25641 :=
  (SpaceCensus.CensusTable.join tile49_0 tile49_1)

private theorem tile50_0 : Holds RankThreeCachedPrices.test 25641 25647 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25641 6 (by kernel_check_true)

private theorem tile50_1 : Holds RankThreeCachedPrices.test 25647 25653 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25647 6 (by kernel_check_true)

theorem pricesRange50 : Holds RankThreeCachedPrices.test 25641 25653 :=
  (SpaceCensus.CensusTable.join tile50_0 tile50_1)

end Levine.RankThreeLowCharts.Chart436
