import Levine.RankThreeLowCharts.Chart441SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart441
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 72823 72855 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72823 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 72855 72887 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72855 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 72823 72887 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart441
