import Levine.RankThreeLowCharts.Chart262SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart262
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds moveAndRange 52984 53016 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52984 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 53016 53048 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53016 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 52984 53048 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart262
