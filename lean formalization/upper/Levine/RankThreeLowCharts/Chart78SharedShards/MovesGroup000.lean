import Levine.RankThreeLowCharts.Chart78SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart78
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 28681 28713 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28681 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 28713 28745 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28713 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 28681 28745 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 28745 28777 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28745 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 28777 28809 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28777 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 28745 28809 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 28809 28841 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28809 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 28841 28873 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28841 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 28809 28873 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 28873 28905 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28873 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 28905 28937 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28905 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 28873 28937 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart78
