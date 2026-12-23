import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds moveAndRange 37013 37045 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37013 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 37045 37077 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37045 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 37013 37077 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart115
