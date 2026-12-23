import Levine.RankThreeLowCharts.Chart260SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart260
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 51840 51872 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51840 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 51872 51904 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51872 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 51840 51904 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart260
