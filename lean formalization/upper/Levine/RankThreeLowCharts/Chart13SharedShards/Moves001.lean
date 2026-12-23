import Levine.RankThreeLowCharts.Chart13SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart13
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 12875 12907 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12875 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 12907 12939 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12907 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 12875 12939 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart13
