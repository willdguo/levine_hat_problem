import Levine.RankThreeLowCharts.Chart174SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart174
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 41420 41452 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41420 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 41452 41484 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41452 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 41420 41484 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 41484 41516 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41484 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 41516 41523 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41516 7 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 41484 41523 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart174
