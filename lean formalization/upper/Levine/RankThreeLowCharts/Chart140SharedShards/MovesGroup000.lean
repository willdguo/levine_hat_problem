import Levine.RankThreeLowCharts.Chart140SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart140
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 39078 39110 :=
  @SpaceCensus.CensusTable.tile moveAndRange 39078 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 39110 39142 :=
  @SpaceCensus.CensusTable.tile moveAndRange 39110 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 39078 39142 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 39142 39174 :=
  @SpaceCensus.CensusTable.tile moveAndRange 39142 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 39174 39206 :=
  @SpaceCensus.CensusTable.tile moveAndRange 39174 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 39142 39206 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 39206 39238 :=
  @SpaceCensus.CensusTable.tile moveAndRange 39206 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 39238 39270 :=
  @SpaceCensus.CensusTable.tile moveAndRange 39238 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 39206 39270 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 39270 39302 :=
  @SpaceCensus.CensusTable.tile moveAndRange 39270 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 39302 39334 :=
  @SpaceCensus.CensusTable.tile moveAndRange 39302 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 39270 39334 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart140
