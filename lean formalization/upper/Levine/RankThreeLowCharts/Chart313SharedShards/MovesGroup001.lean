import Levine.RankThreeLowCharts.Chart313SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart313
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 61875 61907 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61875 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 61907 61939 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61907 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 61875 61939 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 61939 61942 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61939 3 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 61939 61942 :=
  tile5_0

end Levine.RankThreeLowCharts.Chart313
