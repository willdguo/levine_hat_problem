import Levine.RankThreeLowCharts.Chart520SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart520
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 82272 82304 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82272 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 82304 82336 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82304 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 82272 82336 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 82336 82360 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82336 24 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 82336 82360 :=
  tile5_0

end Levine.RankThreeLowCharts.Chart520
