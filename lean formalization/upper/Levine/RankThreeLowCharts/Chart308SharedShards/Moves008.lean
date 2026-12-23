import Levine.RankThreeLowCharts.Chart308SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart308
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 60563 60595 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60563 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 60595 60627 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60595 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 60563 60627 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart308
