import Levine.RankThreeLowCharts.Chart252SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart252
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 50762 50794 :=
  @SpaceCensus.CensusTable.tile moveAndRange 50762 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 50794 50826 :=
  @SpaceCensus.CensusTable.tile moveAndRange 50794 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 50762 50826 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart252
