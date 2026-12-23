import Levine.RankThreeLowCharts.Chart308SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart308
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 60435 60467 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60435 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 60467 60499 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60467 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 60435 60499 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart308
