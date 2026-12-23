import Levine.RankThreeLowCharts.Chart59SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart59
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 26967 26999 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26967 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 26999 27031 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26999 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 26967 27031 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart59
