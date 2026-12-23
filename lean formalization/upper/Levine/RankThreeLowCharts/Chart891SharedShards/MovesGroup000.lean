import Levine.RankThreeLowCharts.Chart891SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart891
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 100129 100161 :=
  @SpaceCensus.CensusTable.tile moveAndRange 100129 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 100161 100193 :=
  @SpaceCensus.CensusTable.tile moveAndRange 100161 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 100129 100193 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 100193 100225 :=
  @SpaceCensus.CensusTable.tile moveAndRange 100193 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 100225 100257 :=
  @SpaceCensus.CensusTable.tile moveAndRange 100225 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 100193 100257 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 100257 100289 :=
  @SpaceCensus.CensusTable.tile moveAndRange 100257 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 100289 100321 :=
  @SpaceCensus.CensusTable.tile moveAndRange 100289 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 100257 100321 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 100321 100353 :=
  @SpaceCensus.CensusTable.tile moveAndRange 100321 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 100353 100385 :=
  @SpaceCensus.CensusTable.tile moveAndRange 100353 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 100321 100385 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart891
