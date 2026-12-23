import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds moveAndRange 37461 37493 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37461 32 (by kernel_check_true)

private theorem tile16_1 : Holds moveAndRange 37493 37525 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37493 32 (by kernel_check_true)

theorem movesRange16 : Holds moveAndRange 37461 37525 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

end Levine.RankThreeLowCharts.Chart115
