import Levine.RankThreeLowCharts.Chart516SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart516
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds moveAndRange 81597 81629 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81597 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 81629 81661 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81629 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 81597 81661 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart516
