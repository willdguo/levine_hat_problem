import Levine.RankThreeLowCharts.Chart4SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart4
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 8347 8379 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8347 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 8379 8411 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8379 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 8347 8411 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 8411 8443 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8411 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 8443 8475 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8443 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 8411 8475 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 8475 8507 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8475 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 8507 8539 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8507 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 8475 8539 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 8539 8571 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8539 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 8571 8603 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8571 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 8539 8603 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart4
