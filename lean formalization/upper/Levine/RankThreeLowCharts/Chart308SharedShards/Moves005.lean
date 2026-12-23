import Levine.RankThreeLowCharts.Chart308SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart308
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 60371 60403 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60371 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 60403 60435 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60403 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 60371 60435 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart308
