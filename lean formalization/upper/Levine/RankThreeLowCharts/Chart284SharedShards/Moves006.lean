import Levine.RankThreeLowCharts.Chart284SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart284
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 57313 57327 :=
  @SpaceCensus.CensusTable.tile moveAndRange 57313 14 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 57313 57327 :=
  tile6_0

end Levine.RankThreeLowCharts.Chart284
