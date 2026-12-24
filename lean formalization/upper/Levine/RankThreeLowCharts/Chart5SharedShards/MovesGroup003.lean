import Levine.RankThreeLowCharts.Chart5SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart5
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 10332 10364 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10332 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 10364 10396 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10364 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 10332 10396 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds moveAndRange 10396 10428 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10396 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 10428 10460 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10428 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 10396 10460 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds moveAndRange 10460 10492 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10460 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 10492 10524 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10492 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 10460 10524 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

private theorem tile15_0 : Holds moveAndRange 10524 10556 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10524 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 10556 10588 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10556 32 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 10524 10588 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart5
