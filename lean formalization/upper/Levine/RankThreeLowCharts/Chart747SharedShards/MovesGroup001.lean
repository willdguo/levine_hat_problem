import Levine.RankThreeLowCharts.Chart747SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart747
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 94179 94211 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94179 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 94211 94243 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94211 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 94179 94243 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 94243 94263 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94243 20 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 94243 94263 :=
  tile5_0

end Levine.RankThreeLowCharts.Chart747
