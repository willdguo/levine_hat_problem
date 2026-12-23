import Levine.RankThreeLowCharts.Chart1075SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1075
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 108655 108687 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108655 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 108687 108719 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108687 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 108655 108719 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart1075
