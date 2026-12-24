import Levine.RankThreeLowCharts.Chart23SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart23
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 15560 15592 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15560 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 15592 15624 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15592 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 15560 15624 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds moveAndRange 15624 15656 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15624 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 15656 15688 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15656 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 15624 15688 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds moveAndRange 15688 15720 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15688 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 15720 15752 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15720 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 15688 15752 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

private theorem tile15_0 : Holds moveAndRange 15752 15784 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15752 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 15784 15816 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15784 32 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 15752 15816 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart23
