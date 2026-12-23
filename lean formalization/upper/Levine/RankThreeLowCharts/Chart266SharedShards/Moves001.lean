import Levine.RankThreeLowCharts.Chart266SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart266
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 55783 55815 :=
  @SpaceCensus.CensusTable.tile moveAndRange 55783 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 55815 55847 :=
  @SpaceCensus.CensusTable.tile moveAndRange 55815 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 55783 55847 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart266
