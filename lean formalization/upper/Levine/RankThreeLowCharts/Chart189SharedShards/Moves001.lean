import Levine.RankThreeLowCharts.Chart189SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart189
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 43242 43274 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43242 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 43274 43306 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43274 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 43242 43306 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart189
