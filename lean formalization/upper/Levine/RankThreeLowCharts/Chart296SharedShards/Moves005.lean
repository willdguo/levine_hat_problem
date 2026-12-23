import Levine.RankThreeLowCharts.Chart296SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart296
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 58697 58729 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58697 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 58729 58761 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58729 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 58697 58761 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart296
