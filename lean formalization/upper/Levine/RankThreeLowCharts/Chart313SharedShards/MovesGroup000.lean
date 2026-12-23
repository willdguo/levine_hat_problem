import Levine.RankThreeLowCharts.Chart313SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart313
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 61619 61651 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61619 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 61651 61683 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61651 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 61619 61683 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 61683 61715 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61683 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 61715 61747 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61715 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 61683 61747 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 61747 61779 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61747 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 61779 61811 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61779 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 61747 61811 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 61811 61843 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61811 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 61843 61875 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61843 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 61811 61875 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart313
