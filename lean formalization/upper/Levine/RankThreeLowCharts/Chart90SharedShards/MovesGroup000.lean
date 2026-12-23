import Levine.RankThreeLowCharts.Chart90SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart90
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 31727 31759 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31727 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 31759 31791 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31759 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 31727 31791 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 31791 31823 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31791 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 31823 31855 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31823 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 31791 31855 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 31855 31887 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31855 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 31887 31919 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31887 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 31855 31919 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 31919 31951 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31919 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 31951 31983 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31951 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 31919 31983 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart90
