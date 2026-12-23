import Levine.RankThreeLowCharts.Chart304SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart304
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 59122 59154 :=
  @SpaceCensus.CensusTable.tile moveAndRange 59122 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 59154 59186 :=
  @SpaceCensus.CensusTable.tile moveAndRange 59154 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 59122 59186 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart304
