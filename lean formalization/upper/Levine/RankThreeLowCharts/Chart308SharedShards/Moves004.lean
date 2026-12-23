import Levine.RankThreeLowCharts.Chart308SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart308
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 60307 60339 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60307 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 60339 60371 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60339 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 60307 60371 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart308
