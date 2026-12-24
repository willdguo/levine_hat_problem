import Levine.RankThreeLowCharts.Chart2SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart2
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile28_0 : Holds moveAndRange 8277 8309 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8277 32 (by kernel_check_true)

private theorem tile28_1 : Holds moveAndRange 8309 8341 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8309 32 (by kernel_check_true)

theorem movesRange28 : Holds moveAndRange 8277 8341 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds moveAndRange 8341 8347 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8341 6 (by kernel_check_true)

theorem movesRange29 : Holds moveAndRange 8341 8347 :=
  tile29_0

end Levine.RankThreeLowCharts.Chart2
