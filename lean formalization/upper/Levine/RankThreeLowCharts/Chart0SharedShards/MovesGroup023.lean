import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile92_0 : Holds moveAndRange 5888 5920 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5888 32 (by kernel_check_true)

private theorem tile92_1 : Holds moveAndRange 5920 5952 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5920 32 (by kernel_check_true)

theorem movesRange92 : Holds moveAndRange 5888 5952 :=
  (SpaceCensus.CensusTable.join tile92_0 tile92_1)

private theorem tile93_0 : Holds moveAndRange 5952 5984 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5952 32 (by kernel_check_true)

private theorem tile93_1 : Holds moveAndRange 5984 6016 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5984 32 (by kernel_check_true)

theorem movesRange93 : Holds moveAndRange 5952 6016 :=
  (SpaceCensus.CensusTable.join tile93_0 tile93_1)

private theorem tile94_0 : Holds moveAndRange 6016 6048 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6016 32 (by kernel_check_true)

private theorem tile94_1 : Holds moveAndRange 6048 6080 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6048 32 (by kernel_check_true)

theorem movesRange94 : Holds moveAndRange 6016 6080 :=
  (SpaceCensus.CensusTable.join tile94_0 tile94_1)

private theorem tile95_0 : Holds moveAndRange 6080 6112 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6080 32 (by kernel_check_true)

private theorem tile95_1 : Holds moveAndRange 6112 6144 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6112 32 (by kernel_check_true)

theorem movesRange95 : Holds moveAndRange 6080 6144 :=
  (SpaceCensus.CensusTable.join tile95_0 tile95_1)

end Levine.RankThreeLowCharts.Chart0
