import Levine.RankThreeLowCharts.Chart266SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart266
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 56167 56171 :=
  @SpaceCensus.CensusTable.tile moveAndRange 56167 4 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 56167 56171 :=
  tile7_0

end Levine.RankThreeLowCharts.Chart266
