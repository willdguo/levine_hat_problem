import Levine.RankThreeLowCharts.Chart308SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart308
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 60115 60147 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60115 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 60147 60179 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60147 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 60115 60179 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart308
