import Levine.RankThreeLowCharts.Chart51SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart51
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 21072 21104 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21072 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 21104 21136 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21104 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 21072 21136 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds moveAndRange 21136 21168 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21136 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 21168 21200 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21168 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 21136 21200 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds moveAndRange 21200 21232 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21200 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 21232 21264 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21232 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 21200 21264 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

private theorem tile15_0 : Holds moveAndRange 21264 21296 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21264 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 21296 21328 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21296 32 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 21264 21328 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart51
