import Levine.RankThreeLowCharts.Chart20SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart20
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds moveAndRange 14538 14570 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14538 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 14570 14602 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14570 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 14538 14602 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart20
