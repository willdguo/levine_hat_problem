import Levine.RankThreeLowCharts.Chart308SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart308
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 60499 60531 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60499 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 60531 60563 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60531 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 60499 60563 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart308
