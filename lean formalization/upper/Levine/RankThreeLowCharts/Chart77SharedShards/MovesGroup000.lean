import Levine.RankThreeLowCharts.Chart77SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart77
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 28105 28137 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28105 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 28137 28169 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28137 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 28105 28169 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 28169 28201 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28169 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 28201 28233 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28201 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 28169 28233 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 28233 28265 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28233 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 28265 28297 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28265 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 28233 28297 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 28297 28329 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28297 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 28329 28361 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28329 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 28297 28361 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart77
