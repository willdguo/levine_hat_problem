import Levine.RankThreeLowCharts.Chart30SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart30
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds moveAndRange 17902 17934 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17902 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 17934 17966 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17934 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 17902 17966 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart30
