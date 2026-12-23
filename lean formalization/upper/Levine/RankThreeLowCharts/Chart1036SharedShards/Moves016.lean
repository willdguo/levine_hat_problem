import Levine.RankThreeLowCharts.Chart1036SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1036
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds moveAndRange 106591 106607 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106591 16 (by kernel_check_true)

theorem movesRange16 : Holds moveAndRange 106591 106607 :=
  tile16_0

end Levine.RankThreeLowCharts.Chart1036
