import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile17_0 : Holds moveAndRange 37525 37557 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37525 32 (by kernel_check_true)

private theorem tile17_1 : Holds moveAndRange 37557 37573 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37557 16 (by kernel_check_true)

theorem movesRange17 : Holds moveAndRange 37525 37573 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart115
