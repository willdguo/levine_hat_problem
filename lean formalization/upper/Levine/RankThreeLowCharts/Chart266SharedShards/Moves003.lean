import Levine.RankThreeLowCharts.Chart266SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart266
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 55911 55943 :=
  @SpaceCensus.CensusTable.tile moveAndRange 55911 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 55943 55975 :=
  @SpaceCensus.CensusTable.tile moveAndRange 55943 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 55911 55975 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart266
