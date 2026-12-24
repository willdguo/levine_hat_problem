import Levine.RankThreeLowCharts.Chart437SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart437
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 71565 71597 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71565 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 71597 71629 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71597 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 71565 71629 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 71629 71661 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71629 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 71661 71686 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71661 25 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 71629 71686 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart437
