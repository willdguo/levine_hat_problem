import Levine.RankThreeLowCharts.Chart7SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart7
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 11506 11538 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11506 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 11538 11540 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11538 2 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 11506 11540 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart7
