import Levine.RankThreeLowCharts.Chart770SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart770
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 94687 94719 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94687 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 94719 94751 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94719 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 94687 94751 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart770
