import Levine.RankThreeLowCharts.Chart99SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart99
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 33088 33120 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33088 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 33120 33152 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33120 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 33088 33152 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart99
