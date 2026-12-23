import Levine.RankThreeLowCharts.Chart450SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart450
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 73612 73644 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73612 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 73644 73646 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73644 2 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 73612 73646 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart450
