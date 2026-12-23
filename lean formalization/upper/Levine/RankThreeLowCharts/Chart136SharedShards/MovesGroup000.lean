import Levine.RankThreeLowCharts.Chart136SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart136
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 38252 38284 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38252 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 38284 38316 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38284 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 38252 38316 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 38316 38348 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38316 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 38348 38380 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38348 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 38316 38380 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 38380 38412 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38380 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 38412 38444 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38412 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 38380 38444 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 38444 38476 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38444 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 38476 38508 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38476 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 38444 38508 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart136
