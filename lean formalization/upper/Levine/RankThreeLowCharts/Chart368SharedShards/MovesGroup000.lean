import Levine.RankThreeLowCharts.Chart368SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart368
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 62781 62813 :=
  @SpaceCensus.CensusTable.tile moveAndRange 62781 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 62813 62845 :=
  @SpaceCensus.CensusTable.tile moveAndRange 62813 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 62781 62845 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 62845 62877 :=
  @SpaceCensus.CensusTable.tile moveAndRange 62845 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 62877 62909 :=
  @SpaceCensus.CensusTable.tile moveAndRange 62877 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 62845 62909 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 62909 62941 :=
  @SpaceCensus.CensusTable.tile moveAndRange 62909 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 62941 62973 :=
  @SpaceCensus.CensusTable.tile moveAndRange 62941 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 62909 62973 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 62973 63005 :=
  @SpaceCensus.CensusTable.tile moveAndRange 62973 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 63005 63037 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63005 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 62973 63037 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart368
