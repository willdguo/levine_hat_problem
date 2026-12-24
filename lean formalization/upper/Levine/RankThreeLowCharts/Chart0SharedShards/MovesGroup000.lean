import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 0 32 :=
  @SpaceCensus.CensusTable.tile moveAndRange 0 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 32 64 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 0 64 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 64 96 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 96 128 :=
  @SpaceCensus.CensusTable.tile moveAndRange 96 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 64 128 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 128 160 :=
  @SpaceCensus.CensusTable.tile moveAndRange 128 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 160 192 :=
  @SpaceCensus.CensusTable.tile moveAndRange 160 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 128 192 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 192 224 :=
  @SpaceCensus.CensusTable.tile moveAndRange 192 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 224 256 :=
  @SpaceCensus.CensusTable.tile moveAndRange 224 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 192 256 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart0
