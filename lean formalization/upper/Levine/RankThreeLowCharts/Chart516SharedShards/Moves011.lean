import Levine.RankThreeLowCharts.Chart516SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart516
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds moveAndRange 81661 81693 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81661 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 81693 81725 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81693 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 81661 81725 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart516
