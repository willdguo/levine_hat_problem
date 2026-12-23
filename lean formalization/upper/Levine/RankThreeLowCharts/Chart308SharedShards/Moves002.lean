import Levine.RankThreeLowCharts.Chart308SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart308
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 60179 60211 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60179 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 60211 60243 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60211 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 60179 60243 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart308
