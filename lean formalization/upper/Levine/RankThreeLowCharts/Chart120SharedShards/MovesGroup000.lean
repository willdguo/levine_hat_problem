import Levine.RankThreeLowCharts.Chart120SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart120
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 37631 37663 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37631 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 37663 37695 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37663 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 37631 37695 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 37695 37727 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37695 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 37727 37759 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37727 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 37695 37759 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 37759 37791 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37759 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 37791 37823 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37791 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 37759 37823 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 37823 37855 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37823 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 37855 37887 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37855 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 37823 37887 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart120
