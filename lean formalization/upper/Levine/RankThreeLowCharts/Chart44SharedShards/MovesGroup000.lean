import Levine.RankThreeLowCharts.Chart44SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart44
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 19083 19115 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19083 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 19115 19147 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19115 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 19083 19147 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 19147 19179 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19147 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 19179 19211 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19179 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 19147 19211 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 19211 19243 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19211 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 19243 19275 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19243 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 19211 19275 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 19275 19307 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19275 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 19307 19339 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19307 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 19275 19339 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart44
