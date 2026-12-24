import Levine.RankThreeLowCharts.Chart465SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart465
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 74293 74325 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74293 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 74325 74357 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74325 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 74293 74357 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 74357 74389 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74357 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 74389 74421 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74389 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 74357 74421 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 74421 74453 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74421 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 74453 74485 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74453 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 74421 74485 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 74485 74517 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74485 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 74517 74549 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74517 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 74485 74549 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart465
