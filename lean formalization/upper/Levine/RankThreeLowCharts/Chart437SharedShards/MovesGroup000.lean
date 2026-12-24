import Levine.RankThreeLowCharts.Chart437SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart437
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 71053 71085 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71053 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 71085 71117 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71085 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 71053 71117 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 71117 71149 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71117 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 71149 71181 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71149 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 71117 71181 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 71181 71213 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71181 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 71213 71245 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71213 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 71181 71245 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 71245 71277 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71245 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 71277 71309 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71277 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 71245 71309 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart437
