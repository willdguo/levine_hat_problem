import Levine.RankThreeLowCharts.Chart435SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart435
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 69466 69498 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69466 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 69498 69530 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69498 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 69466 69530 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 69530 69562 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69530 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 69562 69594 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69562 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 69530 69594 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 69594 69626 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69594 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 69626 69658 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69626 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 69594 69658 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 69658 69690 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69658 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 69690 69722 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69690 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 69658 69722 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart435
