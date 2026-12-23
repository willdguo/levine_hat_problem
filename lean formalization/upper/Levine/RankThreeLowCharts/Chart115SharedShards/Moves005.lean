import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 36757 36789 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36757 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 36789 36821 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36789 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 36757 36821 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart115
