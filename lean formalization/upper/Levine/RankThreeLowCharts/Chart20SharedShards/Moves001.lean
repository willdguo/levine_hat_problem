import Levine.RankThreeLowCharts.Chart20SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart20
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 14026 14058 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14026 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 14058 14090 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14058 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 14026 14090 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart20
