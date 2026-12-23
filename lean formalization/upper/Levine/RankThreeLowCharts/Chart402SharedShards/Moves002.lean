import Levine.RankThreeLowCharts.Chart402SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart402
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 66854 66886 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66854 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 66886 66918 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66886 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 66854 66918 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart402
