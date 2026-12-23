import Levine.RankThreeLowCharts.Chart263SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart263
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 53686 53718 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53686 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 53718 53750 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53718 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 53686 53750 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart263
