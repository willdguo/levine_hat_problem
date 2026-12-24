import Levine.RankThreeLowCharts.Chart56SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart56
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 25133 25165 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25133 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 25165 25197 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25165 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 25133 25197 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 25197 25229 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25197 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 25229 25261 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25229 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 25197 25261 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 25261 25293 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25261 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 25293 25325 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25293 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 25261 25325 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 25325 25357 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25325 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 25357 25389 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25357 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 25325 25389 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart56
