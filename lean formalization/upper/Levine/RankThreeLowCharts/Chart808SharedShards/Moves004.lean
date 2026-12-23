import Levine.RankThreeLowCharts.Chart808SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart808
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 97888 97918 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97888 30 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 97888 97918 :=
  tile4_0

end Levine.RankThreeLowCharts.Chart808
