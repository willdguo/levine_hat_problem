import Levine.RankThreeLowCharts.Chart445SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart445
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 73235 73253 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73235 18 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 73235 73253 :=
  tile4_0

end Levine.RankThreeLowCharts.Chart445
