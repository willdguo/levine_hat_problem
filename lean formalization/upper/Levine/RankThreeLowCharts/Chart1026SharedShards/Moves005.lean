import Levine.RankThreeLowCharts.Chart1026SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1026
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 104670 104702 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104670 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 104702 104734 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104702 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 104670 104734 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart1026
