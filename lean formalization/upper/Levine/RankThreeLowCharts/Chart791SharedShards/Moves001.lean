import Levine.RankThreeLowCharts.Chart791SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart791
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 96851 96873 :=
  @SpaceCensus.CensusTable.tile moveAndRange 96851 22 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 96851 96873 :=
  tile1_0

end Levine.RankThreeLowCharts.Chart791
