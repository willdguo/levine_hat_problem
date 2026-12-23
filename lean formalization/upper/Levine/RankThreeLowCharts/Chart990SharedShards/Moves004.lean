import Levine.RankThreeLowCharts.Chart990SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart990
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 103540 103572 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103540 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 103572 103604 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103572 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 103540 103604 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart990
