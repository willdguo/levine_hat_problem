import Levine.RankThreeLowCharts.Chart441SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart441
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 72887 72919 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72887 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 72919 72939 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72919 20 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 72887 72939 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart441
