import Levine.RankThreeLowCharts.Chart190SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart190
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 43837 43869 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43837 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 43869 43901 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43869 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 43837 43901 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart190
