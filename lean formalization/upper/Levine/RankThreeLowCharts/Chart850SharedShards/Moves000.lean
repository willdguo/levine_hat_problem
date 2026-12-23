import Levine.RankThreeLowCharts.Chart850SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart850
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 98995 99027 :=
  @SpaceCensus.CensusTable.tile moveAndRange 98995 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 99027 99059 :=
  @SpaceCensus.CensusTable.tile moveAndRange 99027 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 98995 99059 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart850
