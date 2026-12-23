import Levine.RankThreeLowCharts.Chart441SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart441
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 72631 72663 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72631 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 72663 72695 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72663 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 72631 72695 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart441
