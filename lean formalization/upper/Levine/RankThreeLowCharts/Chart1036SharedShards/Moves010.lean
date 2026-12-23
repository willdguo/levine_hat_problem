import Levine.RankThreeLowCharts.Chart1036SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1036
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds moveAndRange 106207 106239 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106207 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 106239 106271 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106239 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 106207 106271 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart1036
