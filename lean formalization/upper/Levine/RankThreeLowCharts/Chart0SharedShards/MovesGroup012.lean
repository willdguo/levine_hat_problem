import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile48_0 : Holds moveAndRange 3072 3104 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3072 32 (by kernel_check_true)

private theorem tile48_1 : Holds moveAndRange 3104 3136 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3104 32 (by kernel_check_true)

theorem movesRange48 : Holds moveAndRange 3072 3136 :=
  (SpaceCensus.CensusTable.join tile48_0 tile48_1)

private theorem tile49_0 : Holds moveAndRange 3136 3168 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3136 32 (by kernel_check_true)

private theorem tile49_1 : Holds moveAndRange 3168 3200 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3168 32 (by kernel_check_true)

theorem movesRange49 : Holds moveAndRange 3136 3200 :=
  (SpaceCensus.CensusTable.join tile49_0 tile49_1)

private theorem tile50_0 : Holds moveAndRange 3200 3232 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3200 32 (by kernel_check_true)

private theorem tile50_1 : Holds moveAndRange 3232 3264 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3232 32 (by kernel_check_true)

theorem movesRange50 : Holds moveAndRange 3200 3264 :=
  (SpaceCensus.CensusTable.join tile50_0 tile50_1)

private theorem tile51_0 : Holds moveAndRange 3264 3296 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3264 32 (by kernel_check_true)

private theorem tile51_1 : Holds moveAndRange 3296 3328 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3296 32 (by kernel_check_true)

theorem movesRange51 : Holds moveAndRange 3264 3328 :=
  (SpaceCensus.CensusTable.join tile51_0 tile51_1)

end Levine.RankThreeLowCharts.Chart0
