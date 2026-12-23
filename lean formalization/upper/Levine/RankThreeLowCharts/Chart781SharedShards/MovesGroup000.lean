import Levine.RankThreeLowCharts.Chart781SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart781
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 95259 95291 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95259 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 95291 95323 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95291 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 95259 95323 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 95323 95355 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95323 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 95355 95387 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95355 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 95323 95387 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 95387 95419 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95387 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 95419 95451 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95419 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 95387 95451 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 95451 95483 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95451 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 95483 95515 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95483 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 95451 95515 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart781
