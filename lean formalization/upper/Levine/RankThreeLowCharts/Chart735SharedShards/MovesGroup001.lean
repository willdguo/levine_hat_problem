import Levine.RankThreeLowCharts.Chart735SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart735
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 93461 93493 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93461 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 93493 93525 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93493 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 93461 93525 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 93525 93557 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93525 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 93557 93573 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93557 16 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 93525 93573 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart735
