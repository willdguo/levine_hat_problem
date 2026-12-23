import Levine.RankThreeLowCharts.Chart174SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart174
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 41164 41196 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41164 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 41196 41228 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41196 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 41164 41228 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 41228 41260 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41228 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 41260 41292 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41260 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 41228 41292 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 41292 41324 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41292 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 41324 41356 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41324 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 41292 41356 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 41356 41388 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41356 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 41388 41420 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41388 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 41356 41420 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart174
