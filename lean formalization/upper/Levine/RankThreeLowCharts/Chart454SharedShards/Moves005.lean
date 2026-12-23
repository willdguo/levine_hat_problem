import Levine.RankThreeLowCharts.Chart454SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart454
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 73997 74013 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73997 16 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 73997 74013 :=
  tile5_0

end Levine.RankThreeLowCharts.Chart454
