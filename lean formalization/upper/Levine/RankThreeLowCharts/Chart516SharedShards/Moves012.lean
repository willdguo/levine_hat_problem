import Levine.RankThreeLowCharts.Chart516SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart516
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 81725 81757 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81725 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 81757 81789 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81757 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 81725 81789 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart516
