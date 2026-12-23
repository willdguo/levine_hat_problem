import Levine.RankThreeLowCharts.Chart770SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart770
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 94879 94911 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94879 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 94911 94943 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94911 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 94879 94943 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart770
