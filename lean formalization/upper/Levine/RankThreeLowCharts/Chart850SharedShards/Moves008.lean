import Levine.RankThreeLowCharts.Chart850SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart850
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 99507 99531 :=
  @SpaceCensus.CensusTable.tile moveAndRange 99507 24 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 99507 99531 :=
  tile8_0

end Levine.RankThreeLowCharts.Chart850
