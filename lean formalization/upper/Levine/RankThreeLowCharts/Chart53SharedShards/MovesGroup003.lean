import Levine.RankThreeLowCharts.Chart53SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart53
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 22411 22443 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22411 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 22443 22475 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22443 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 22411 22475 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds moveAndRange 22475 22507 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22475 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 22507 22539 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22507 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 22475 22539 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds moveAndRange 22539 22571 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22539 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 22571 22603 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22571 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 22539 22603 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

private theorem tile15_0 : Holds moveAndRange 22603 22635 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22603 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 22635 22667 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22635 32 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 22603 22667 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart53
