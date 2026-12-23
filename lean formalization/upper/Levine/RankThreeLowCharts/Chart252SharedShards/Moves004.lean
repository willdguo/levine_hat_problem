import Levine.RankThreeLowCharts.Chart252SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart252
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 50698 50730 :=
  @SpaceCensus.CensusTable.tile moveAndRange 50698 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 50730 50762 :=
  @SpaceCensus.CensusTable.tile moveAndRange 50730 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 50698 50762 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart252
