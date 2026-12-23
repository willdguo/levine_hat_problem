import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 36693 36725 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36693 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 36725 36757 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36725 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 36693 36757 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart115
